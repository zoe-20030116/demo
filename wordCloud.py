import jieba
from matplotlib import pyplot as plt
from wordcloud import WordCloud
import numpy as np
from PIL import Image
from pymysql import connect


def get_img(field, targetImageSrc, resImageSrc):
    # Connect to MySQL database
    conn = connect(host="localhost", user="root", passwd="root", database="design_douban_book", charset="utf8mb4")
    cursor = conn.cursor()

    # SQL query to get text field data from the database
    sql = f"SELECT {field} FROM booklist"
    cursor.execute(sql)
    data = cursor.fetchall()

    # Combine all text data into one string
    text = ''
    for i in data:
        if i[0] != '':  # Skip empty values
            tarArr = i
            for j in tarArr:
                text += j

    cursor.close()
    conn.close()

    # Perform word segmentation using jieba
    data_cut = jieba.cut(text, cut_all=False)
    string = ' '.join(data_cut)

    # Load mask image (this will be used to shape the word cloud)
    img = Image.open(targetImageSrc)
    ima_arr = np.array(img)

    # Create the word cloud with a valid TrueType font (use Arial as a fallback)
    wc = WordCloud(
        background_color='#fff',  # Set background color
        font_path='STHUPO.TTF',
        # Use a known TrueType font (replace with path to another valid font if needed)
        mask=ima_arr  # Use image mask for the shape
    )

    # Generate word cloud from text
    wc.generate_from_text(string)

    # Display the word cloud image
    fig = plt.figure(1)
    plt.imshow(wc, interpolation='bilinear')
    plt.axis('off')  # Hide axes

    # Save the word cloud image to the specified file
    plt.savefig(resImageSrc, dpi=800, bbox_inches='tight', pad_inches=-0.1)


# Call the function
get_img('title', './static/cloudImg/love.jpg', './static/cloudImg/titleCloud.png')
get_img('summary', './static/cloudImg/tree.jpg', './static/cloudImg/summaryCloud.png')
