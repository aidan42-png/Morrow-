.class final Lstudio/morrow/workspace/QwenFiles;
.super Ljava/lang/Object;
.source "QwenFiles.java"


# static fields
.field private static final CDN:Ljava/lang/String; = "https://huggingface.co/mradermacher/Huihui-Qwen3.5-4B-abliterated-GGUF/resolve/9d3aebb998fcf084086a3d1c60c31035fcfbf8e1/Huihui-Qwen3.5-4B-abliterated."

.field private static final MODEL_SIZE:J = 0x920df540L

.field private static final VISION_SIZE:J = 0x15de5e80L

.field private static volatile error:Ljava/lang/String;

.field private static volatile percent:I

.field private static volatile state:Ljava/lang/String;


# instance fields
.field private final app:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-string v0, "idle"

    sput-object v0, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    .line 21
    const-string v0, ""

    sput-object v0, Lstudio/morrow/workspace/QwenFiles;->error:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lstudio/morrow/workspace/QwenFiles;->app:Landroid/content/Context;

    return-void
.end method

.method private static good(Ljava/io/File;J)Z
    .locals 2

    .line 28
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static partial(Ljava/io/File;)Ljava/io/File;
    .locals 2

    .line 27
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ".part"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static transfer(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;J)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    move-object/from16 v0, p0

    move-wide/from16 v1, p2

    invoke-static {v0, v1, v2}, Lstudio/morrow/workspace/QwenFiles;->good(Ljava/io/File;J)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 82
    :cond_0
    invoke-static/range {p0 .. p0}, Lstudio/morrow/workspace/QwenFiles;->partial(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    .line 83
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    .line 84
    cmp-long v6, v4, v1

    const-wide/16 v7, 0x0

    if-lez v6, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v4

    if-eqz v4, :cond_1

    move-wide v4, v7

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not reset the download."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_2
    :goto_0
    const-string v6, "downloading"

    sput-object v6, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    .line 86
    cmp-long v6, v4, v1

    const/4 v9, -0x1

    const/high16 v10, 0x20000

    const/4 v11, 0x0

    if-gez v6, :cond_c

    .line 87
    new-instance v6, Ljava/net/URL;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "https://huggingface.co/mradermacher/Huihui-Qwen3.5-4B-abliterated-GGUF/resolve/9d3aebb998fcf084086a3d1c60c31035fcfbf8e1/Huihui-Qwen3.5-4B-abliterated."

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    move-object/from16 v13, p1

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v6, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v6

    check-cast v6, Ljavax/net/ssl/HttpsURLConnection;

    .line 89
    const/4 v12, 0x1

    :try_start_0
    invoke-virtual {v6, v12}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    .line 90
    const/16 v13, 0x4e20

    invoke-virtual {v6, v13}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    const v13, 0x88b8

    invoke-virtual {v6, v13}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 91
    const-string v13, "Accept-Encoding"

    const-string v14, "identity"

    invoke-virtual {v6, v13, v14}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 92
    cmp-long v13, v4, v7

    const-string v14, "-"

    if-lez v13, :cond_3

    :try_start_1
    const-string v13, "Range"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "bytes="

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v13, v12}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :cond_3
    invoke-virtual {v6}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v12

    .line 94
    const/16 v13, 0xc8

    if-ne v12, v13, :cond_4

    move-wide v4, v7

    goto :goto_1

    .line 95
    :cond_4
    const/16 v13, 0xce

    if-ne v12, v13, :cond_b

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "bytes "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-wide/16 v13, 0x1

    sub-long v13, v1, v13

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "Content-Range"

    invoke-virtual {v6, v13}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_b

    .line 97
    :goto_1
    invoke-virtual {v6}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    new-instance v13, Ljava/io/FileOutputStream;

    cmp-long v7, v4, v7

    if-lez v7, :cond_5

    const/4 v7, 0x1

    goto :goto_2

    :cond_5
    move v7, v11

    :goto_2
    invoke-direct {v13, v3, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 98
    :try_start_3
    new-array v7, v10, [B

    .line 99
    :goto_3
    invoke-virtual {v12, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-eq v8, v9, :cond_7

    int-to-long v14, v8

    add-long/2addr v4, v14

    cmp-long v14, v4, v1

    if-gtz v14, :cond_6

    invoke-virtual {v13, v7, v11, v8}, Ljava/io/FileOutputStream;->write([BII)V

    add-long v14, p5, v4

    const-wide/16 v16, 0x64

    mul-long v14, v14, v16

    const-wide v16, 0xa7ec53c0L

    div-long v14, v14, v16

    long-to-int v8, v14

    sput v8, Lstudio/morrow/workspace/QwenFiles;->percent:I

    goto :goto_3

    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The download returned an unexpected file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 100
    :cond_7
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 101
    cmp-long v4, v4, v1

    if-nez v4, :cond_9

    .line 102
    :try_start_4
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v12, :cond_8

    :try_start_5
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 103
    :cond_8
    invoke-virtual {v6}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    goto :goto_6

    .line 101
    :cond_9
    :try_start_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The download is incomplete. Tap Resume download."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 97
    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_7
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_8
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    move-object v1, v0

    if-eqz v12, :cond_a

    :try_start_9
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object v2, v0

    :try_start_a
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_5
    throw v1

    .line 96
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The download server is unavailable. Try again on Wi-Fi."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 103
    :catchall_4
    move-exception v0

    invoke-virtual {v6}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    throw v0

    .line 105
    :cond_c
    :goto_6
    const-string v4, "verifying"

    sput-object v4, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    .line 106
    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    .line 107
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 108
    :try_start_b
    new-array v6, v10, [B

    :goto_7
    invoke-virtual {v5, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-eq v7, v9, :cond_d

    invoke-virtual {v4, v6, v11, v7}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_7

    .line 109
    :cond_d
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 110
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v4

    array-length v6, v4

    :goto_8
    if-ge v11, v6, :cond_e

    aget-byte v7, v4, v11

    and-int/lit16 v8, v7, 0xff

    ushr-int/lit8 v8, v8, 0x4

    const/16 v9, 0x10

    invoke-static {v8, v9}, Ljava/lang/Character;->forDigit(II)C

    move-result v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    and-int/lit8 v7, v7, 0xf

    invoke-static {v7, v9}, Ljava/lang/Character;->forDigit(II)C

    move-result v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    .line 111
    :cond_e
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v1, v6, v1

    if-nez v1, :cond_10

    move-object/from16 v1, p4

    invoke-virtual {v1, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 112
    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 113
    return-void

    .line 112
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not save the verified download."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 111
    :cond_10
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    new-instance v0, Ljava/io/IOException;

    const-string v1, "The download did not pass its integrity check. Try again."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 107
    :catchall_5
    move-exception v0

    move-object v1, v0

    :try_start_c
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_9

    :catchall_6
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v1
.end method


# virtual methods
.method isDownloading()Z
    .locals 2

    .line 47
    const-string v0, "downloading"

    sget-object v1, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "verifying"

    sget-object v1, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method synthetic lambda$start$0$studio-morrow-workspace-QwenFiles()V
    .locals 15

    .line 55
    :try_start_0
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->model()Ljava/io/File;

    move-result-object v0

    const-wide v1, 0x920df540L

    invoke-static {v0, v1, v2}, Lstudio/morrow/workspace/QwenFiles;->good(Ljava/io/File;J)Z

    move-result v0

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_0

    move-wide v1, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->model()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lstudio/morrow/workspace/QwenFiles;->partial(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    sub-long/2addr v1, v5

    .line 56
    :goto_0
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->vision()Ljava/io/File;

    move-result-object v0

    const-wide/32 v5, 0x15de5e80

    invoke-static {v0, v5, v6}, Lstudio/morrow/workspace/QwenFiles;->good(Ljava/io/File;J)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->vision()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lstudio/morrow/workspace/QwenFiles;->partial(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    sub-long v3, v5, v3

    :goto_1
    add-long/2addr v1, v3

    .line 57
    iget-object v0, p0, Lstudio/morrow/workspace/QwenFiles;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v3

    const-wide/32 v5, 0x11e1a300

    add-long/2addr v1, v5

    cmp-long v0, v3, v1

    if-ltz v0, :cond_2

    .line 58
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->model()Ljava/io/File;

    move-result-object v1

    const-string v2, "IQ4_XS.gguf"

    const-string v5, "31bb3a1ce37e03e861e4fdba3bf7eea94b1b33dd9eec9a83907fca8d71a338de"

    const-wide/16 v6, 0x0

    const-wide v3, 0x920df540L

    invoke-static/range {v1 .. v7}, Lstudio/morrow/workspace/QwenFiles;->transfer(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;J)V

    .line 59
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->vision()Ljava/io/File;

    move-result-object v8

    const-string v9, "mmproj-Q8_0.gguf"

    const-string v12, "650e2af8754b8b10e21debdbaf352cab43cd2435ec8ed56b893b9b581ae4a95c"

    const-wide v13, 0x920df540L

    const-wide/32 v10, 0x15de5e80

    invoke-static/range {v8 .. v14}, Lstudio/morrow/workspace/QwenFiles;->transfer(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;J)V

    .line 61
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lstudio/morrow/workspace/QwenFiles;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "qwen35-q4km.gguf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 62
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lstudio/morrow/workspace/QwenFiles;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "qwen35-q4km.partial"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 63
    const-string v0, "ready"

    sput-object v0, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    .line 68
    goto :goto_3

    .line 57
    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Free at least 3.2 GB for a fresh download, then try again."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    :catch_0
    move-exception v0

    .line 65
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 66
    if-eqz v0, :cond_4

    const-string v1, "Free "

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "The "

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "Could not "

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    goto :goto_2

    :cond_4
    const-string v0, "Download interrupted. Tap Resume download to continue."

    :goto_2
    sput-object v0, Lstudio/morrow/workspace/QwenFiles;->error:Ljava/lang/String;

    .line 67
    const-string v0, "error"

    sput-object v0, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    .line 69
    :goto_3
    return-void
.end method

.method model()Ljava/io/File;
    .locals 3

    .line 25
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lstudio/morrow/workspace/QwenFiles;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "qwen35-4b.gguf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method ready()Z
    .locals 3

    .line 29
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->model()Ljava/io/File;

    move-result-object v0

    const-wide v1, 0x920df540L

    invoke-static {v0, v1, v2}, Lstudio/morrow/workspace/QwenFiles;->good(Ljava/io/File;J)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->vision()Ljava/io/File;

    move-result-object v0

    const-wide/32 v1, 0x15de5e80

    invoke-static {v0, v1, v2}, Lstudio/morrow/workspace/QwenFiles;->good(Ljava/io/File;J)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method remove()V
    .locals 6

    .line 72
    const-class v0, Lstudio/morrow/workspace/QwenFiles;

    monitor-enter v0

    .line 73
    :try_start_0
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->isDownloading()Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 74
    :cond_0
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->model()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->vision()Ljava/io/File;

    move-result-object v2

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->model()Ljava/io/File;

    move-result-object v3

    invoke-static {v3}, Lstudio/morrow/workspace/QwenFiles;->partial(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->vision()Ljava/io/File;

    move-result-object v4

    invoke-static {v4}, Lstudio/morrow/workspace/QwenFiles;->partial(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_2

    aget-object v4, v1, v3

    .line 75
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4

    if-nez v4, :cond_1

    const-string v1, "Could not remove the download."

    sput-object v1, Lstudio/morrow/workspace/QwenFiles;->error:Ljava/lang/String;

    const-string v1, "error"

    sput-object v1, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    monitor-exit v0

    return-void

    .line 74
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 77
    :cond_2
    sput v2, Lstudio/morrow/workspace/QwenFiles;->percent:I

    const-string v1, ""

    sput-object v1, Lstudio/morrow/workspace/QwenFiles;->error:Ljava/lang/String;

    const-string v1, "idle"

    sput-object v1, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    .line 78
    monitor-exit v0

    .line 79
    return-void

    .line 78
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method start()V
    .locals 3

    .line 49
    const-class v0, Lstudio/morrow/workspace/QwenFiles;

    monitor-enter v0

    .line 50
    :try_start_0
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->unsupported()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->ready()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->isDownloading()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    const/4 v1, 0x0

    sput v1, Lstudio/morrow/workspace/QwenFiles;->percent:I

    const-string v1, ""

    sput-object v1, Lstudio/morrow/workspace/QwenFiles;->error:Ljava/lang/String;

    const-string v1, "downloading"

    sput-object v1, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    .line 52
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lstudio/morrow/workspace/QwenFiles$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lstudio/morrow/workspace/QwenFiles$$ExternalSyntheticLambda0;-><init>(Lstudio/morrow/workspace/QwenFiles;)V

    const-string v2, "Morrow Qwen download"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 69
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 70
    return-void

    .line 50
    :cond_1
    :goto_0
    :try_start_1
    monitor-exit v0

    return-void

    .line 52
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method status()Ljava/lang/String;
    .locals 3

    .line 40
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->unsupported()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unsupported:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 41
    :cond_0
    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->ready()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "ready"

    return-object v0

    .line 42
    :cond_1
    const-string v0, "downloading"

    sget-object v1, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "downloading:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lstudio/morrow/workspace/QwenFiles;->percent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 43
    :cond_2
    const-string v0, "error"

    sget-object v1, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "error:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lstudio/morrow/workspace/QwenFiles;->error:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 44
    :cond_3
    const-string v0, "idle"

    sget-object v1, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->model()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lstudio/morrow/workspace/QwenFiles;->partial(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->vision()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lstudio/morrow/workspace/QwenFiles;->partial(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->model()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lstudio/morrow/workspace/QwenFiles;->vision()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    const-string v0, "paused"

    return-object v0

    .line 45
    :cond_5
    sget-object v0, Lstudio/morrow/workspace/QwenFiles;->state:Ljava/lang/String;

    return-object v0
.end method

.method unsupported()Ljava/lang/String;
    .locals 4

    .line 31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_3

    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 32
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lstudio/morrow/workspace/QwenFiles;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libmorrow-qwen.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    invoke-virtual {v0}, Ljava/io/File;->canExecute()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "The Qwen 4B runtime is unavailable on this device."

    return-object v0

    .line 34
    :cond_1
    iget-object v0, p0, Lstudio/morrow/workspace/QwenFiles;->app:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 35
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 36
    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget-wide v0, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide v2, 0x12a05f200L

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    const-string v0, "This device has too little RAM for Qwen 4B. Use Cloud AI or the small text model."

    return-object v0

    .line 37
    :cond_2
    const-string v0, ""

    return-object v0

    .line 31
    :cond_3
    :goto_0
    const-string v0, "Qwen 4B needs 64-bit Android 9 or later."

    return-object v0
.end method

.method vision()Ljava/io/File;
    .locals 3

    .line 26
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lstudio/morrow/workspace/QwenFiles;->app:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "qwen35-4b-vision.gguf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
