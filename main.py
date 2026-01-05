import pandas as pd
import os

cgss_file_names = [
    "JustUsJustice",
    "スウィート・ミント",
    "ドレミファクトリー",
    "なつっこ音頭",
    "プレイ・ウィズ・ミー",
    "レア",
    "輝けビートシューター",
    "共通セリフ",
    "疾風のストライカー",
    "青空エール",
    "秘密のブルーローズ",
    "明日へのフラッグ"
]

moba_file_names = [
    "7thアニバーサリー",
    "アクティブサファリ",
    "オーバーラップ",
    "クラシカルフィールド",
    "ナデシコIC",
    "ニフティーダイナモ",
    "バニーガール",
    "ブライダルセレクション",
    "ブルーミングエリア",
    "フレッシュセレクト",
    "モードストライカー",
    "レア",
    "ロワイヤルスタイルNP",
    "疾風のストライカー",
    "晴天のファンタジスタ",
    "茶道の大和撫子",
    "明日へのフラッグ"
]

cgss_saying_list = [
    "セリフ",
    "台詞"
]

moba_saying_list = [
    "あいさつ.1",
    "加入.1"
    "ガチャ演出.1"
]

def main():
    for file_name in cgss_file_names:
        cgss_process("data/cgss/{}".format(file_name))
    #for file_name in moba_file_names:
    #    moba_process(file_name)

def cgss_process(file_name):
    dfs = pd.read_html(file_name, header=0)
    print(len(dfs))
    dfs = [df for df in dfs if df.columns.isin(cgss_saying_list).any()]

    for df in dfs:
        column_names = df.columns.intersection(cgss_saying_list)
        df = df[column_names]
        text_data = df.to_string()
        for index, row in df.iterrows():
            print(" ".join(map(str, row.values)))

def moba_process(file_name):
    dfs = pd.read_html("data/mobage/{}".format(file_name), header=0)
    dfs = [df for df in dfs if df.columns.isin(moba_saying_list).any()]

    for df in dfs:
        column_names = df.columns.intersection(moba_saying_list)
        df = df[column_names]
        text_data = df.to_string()
        for index, row in df.iterrows():
            print(" ".join(map(str, row.values)))

if __name__ == "__main__":
    main()

