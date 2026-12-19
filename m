Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1A3606A332
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Zh6czZhJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h95P52Il
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 040934120B;
	Sat, 19 Dec 2026 07:24:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NtaXnbRFlCIR; Sat, 19 Dec 2026 07:24:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0C4F41212
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797665087;
	b=fTS9HUNoZyHYu2PedcTiqHco2bCl+/h7FWpB8U2HMNYygClNIX//2y6wg+RWRWEaLoCO
	 iHMdDeowD+0fluqQ3+1KFtv/F2eNMvRPvDeZ+wDqhqR7+aSc4bN+oR7IXOtr+ocg5NNU8
	 lI0reLrdHbVtew+X5/CaEXWz2l8RmVMv1rp3cJGKIGLcFYBxhOIxXTt+ss5UR+muw3B52
	 qHeWCX/rkFmirKojOlCqccTkwh4Hot/pb7roiXVu2g4XCp7wxVHVT+NtjfTeGU/+gPXAp
	 JBvcpKQ8Wryxy3g3FU2c09kMseuPwQb+sayMAgOdUt8P+1xJ0g5Cv7j7rhMV4q/ZbIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797665087;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=akD/3IA084Cbg3RmLLCBddYsfG6UEIQKuN7RMP7+HUA=;
	b=knuK4kF3mzf4EGZW3FZiVBEBYayaR20FAp1I90874wXgqLeXwIsK9MhyYY8Uz65032Jn
	 M31p4Uvj6857fUILKdN6j1kwAQjOeitylZmIVjCcuo1ZdZBrQDe6MMxCFLroKut4nWhdT
	 9EYV/pLZ6K9JO8hjTSc8vdlzhF1CzeDXRcY5svizbedix8oaPnor9fanXLsAedqvq3nB2
	 nB1TV8qixhfficwwBM/ZWETlTv+rLmnJRwZsB2BXSOWKtPZWWj1dX1AI0xS4i02/g9fm+
	 SQgV8CqtgLhWfHSpxJvUTAWvB5gKqVVshKadxAhg5+NZGc4ydkyT1Hb5MvLhWeCQOrA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797665087;
	bh=akD/3IA084Cbg3RmLLCBddYsfG6UEIQKuN7RMP7+HUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zh6czZhJYRKIUXceGUh+fgASAcAfEvQwLq7iWgKTM30qrWTfSPWRu8hpYhaodpt7Z
	 pC2+pgA7Csrya0YlcAQff0R9nGDSK/yzqWNFZg6FmcA3O5bDq7j3FCfmVgdIGm2rnP
	 CrUfjeWYClJxABOymFGxgkcRh5VMydkrW5zH6YbmEjQZR/T4rKvhqsZDbUXQrzz6lf
	 wGruKOrrPFwRkJWE1Ye4CPzuZLbGX6KsvGCrXec7JHymAZNwcddrrQOPSW53oj92FN
	 7apTYSbtGqPG+9TJa3g5bW3N4cMDDrJfV3iFJIhh3hKuQQRUQq9yxn14XPGv4jUeuc
	 H9r+rPH4yHspQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0C4F41212;
	Sat, 19 Dec 2026 07:24:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A1CD11A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9F492400EF
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hg0kbpNZ46P5 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 02:47:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B91D040070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::82d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::82d; helo=mail-qt1-x82d.google.com;
 envelope-from=pmazzini@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=h95P52Il
Received: from mail-qt1-x82d.google.com (mail-qt1-x82d.google.com
 [IPv6:2607:f8b0:4864:20::82d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B91D040070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 02:47:16 +0000 (UTC)
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-560203069c7so32405041cf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797648435; x=1798253235;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=akD/3IA084Cbg3RmLLCBddYsfG6UEIQKuN7RMP7+HUA=;
 b=h95P52IlTdYyMnGhMmvHupn1/qM2YbYKQS/E4iTyeEvZ1Sy5qJSxMKWU8ynFXY9faR
 XI7seDWLGe9BymimCe4tO/Jbd4GOAVcqPXx42QQikdKlnr6ZwbXwVRdg0XA3eobwV+Dl
 eb5OicH9T5UXuNfVMrWIfp067yxLhEPjQ1zdyqX3yrQ4kX7zHivaVR/cORn06r5O8koc
 t6okqT3CZL9HKOpzuapYEhSihaBQ+AoUjU1a9z6UTuKnugHicH1zAm2Qe/qMhSw4JxSz
 2OoMhQtZXyhfitE4+QVAmoEe4Olx3/tSZ2xZtOhryLrUZd2J4WilW1fYUzH51BfsNB5X
 1Xog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797648435; x=1798253235;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=akD/3IA084Cbg3RmLLCBddYsfG6UEIQKuN7RMP7+HUA=;
 b=M/IEEAOwkKYxWzih1tlGtBJxhnR/yYubNGG0Bx/GrQw8WD+2exSSxc0sPj5ohdvFp4
 cyo8y2rUzIugsfU2AN5XNhTVQf4J3JBzjFTS7qzf5sWL7Neh5/KoFtkL5iFy9ITQ1kOT
 LE4fVIJA7f7omtQTl1yTiULf+3UJdLEoqkSPU7HETxAFXGUdUOj6RAaEGu1URmDsXYp4
 SzWdLwE/oKQDGIvBwxTtFoFF3STvRY5ZxyiUuXAIWBOezIhOhG1xvR5nTBZx5FXvkQMy
 HDOIUx+JbVmSQARBxzH8yFqnpTV1Dz0BzHr1KNmiQtkMj3HjRm8CQp6SUN7z5gnnUMbv
 LHIw==
X-Forwarded-Encrypted: i=1;
 AL+hErGkwgmg5qDkyCN/THNL2mpxDPcNuOcQEvt+Sgnr5G2htV3tMW+mOzrB8f9ssrcu+nC6p1Hm3II=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEekB0kBzms9w1AUAS4P2DN74B+cHydqTjFmOtTaJH45Lu5+GVO
 bkWswP36Qmiev41sfGwkFwOeyHLRcg5x/z6/zuTvnwbki/HYGzbU+FXW8ZjY5Xbc9nc=
X-Gm-Gg: AZFdTZcfJ/rVnMqhCr/6tKgS3/7WbsnPvsOXm6I9P4bpBFb4FNDb49S4axvqwpruZ31
 cFOBaRpG91ZqXQo6iBwXswwVPhpzJxtKnfQhlc6OJShtxH3aUCbLOJnip06ae/Bn29DSZsdm3vY
 q7tSIPpE/Ex2oK0nos67c3GMjaVUw0xbmR9YkK7WrXjMW5z3jbs92isY4DMRmpwTrLO04QkYgGD
 zj1q5F4geWU+sHK45iCRRtLrKFpFJvTOfPF2SVt6cT3rblsjFV4DF2/3dbLFvK8lqvnhFm6VqDK
 ZDe9EfJuwG86Ocwj1qlxQGX97XEBONsEqkPqiRW5Br5972D0aDZS3wKQ3nq7GfwXizQJ0KtisWX
 UyXwpZcEBdX7uTIZ/7AxyH5Y96y3l6JvToo3rz1jHmjLWkROLM3EJmfuj/qlb9vNrPXiRi4n0yA
 UKmrMvcLx3p+JncGwVS8nw/YXZRXA5jJQaNotbSub+6lhFOsgelzOZ+M0N3OmuxqhrAu7Ecft6U
 /mrhLJR4bdnjz4u3nTCInEnoY3/2n67vFa18wrE0NOb0upoKFzMY/wOVGFXhvTZKtAVnjdaYhyn
 awMkBOv4vso1dzQ8axfAONyI2TzbSGjK1XyPVEA+Jtn/YKj7b6IL1+U+5ip9eCj1DpUytrUNx2f
 f
X-Received: by 2002:ac8:5f96:0:b0:560:288f:baca with SMTP id
 d75a77b69052e-5606a4cf8c1mr7903591cf.8.1797648435252; 
 Fri, 18 Dec 2026 18:47:15 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:7657])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a66d768sm4365171cf.20.2026.12.18.18.47.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 18:47:14 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Quentin Schulz <u-boot@0leil.net>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas Karlman <jonas@kwiboo.se>, u-boot@lists.u-boot-project.org
Subject: [PATCH 3/4] misc: rockchip-otp: Keep the variant data in plat
Date: Sat, 19 Dec 2026 02:46:45 +0000
Message-ID: <20261219024646.401591-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219024646.401591-1-pmazzini@gmail.com>
References: <20261219024646.401591-1-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 07:24:23 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Look up the variant data once in of_to_plat() and keep it in plat, so
that it can depend on more than the compatible. Move of_to_plat() and
probe() below the variant data, where the next patch needs them.

No functional change.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 drivers/misc/rockchip-otp.c | 60 +++++++++++++++++++------------------
 1 file changed, 31 insertions(+), 29 deletions(-)

diff --git a/drivers/misc/rockchip-otp.c b/drivers/misc/rockchip-otp.c
index 64b6238981b..7f46daa3456 100644
--- a/drivers/misc/rockchip-otp.c
+++ b/drivers/misc/rockchip-otp.c
@@ -68,10 +68,6 @@
 #define RV1126_OTP_NVM_RDATA		0x24
 #define RV1126_OTP_READ_ST		0x30
 
-struct rockchip_otp_plat {
-	void __iomem *base;
-};
-
 struct rockchip_otp_data {
 	int (*init)(struct udevice *dev);
 	int (*read)(struct udevice *dev, int offset, void *buf, int size);
@@ -80,6 +76,11 @@ struct rockchip_otp_data {
 	int block_size;
 };
 
+struct rockchip_otp_plat {
+	void __iomem *base;
+	const struct rockchip_otp_data *data;
+};
+
 #if defined(DEBUG)
 static int dump_otp(struct cmd_tbl *cmdtp, int flag,
 		    int argc, char *const argv[])
@@ -285,8 +286,8 @@ static int rockchip_rv1126_otp_read(struct udevice *dev, int offset, void *buf,
 static int rockchip_otp_read(struct udevice *dev, int offset,
 			     void *buf, int size)
 {
-	const struct rockchip_otp_data *data =
-		(void *)dev_get_driver_data(dev);
+	struct rockchip_otp_plat *plat = dev_get_plat(dev);
+	const struct rockchip_otp_data *data = plat->data;
 	u32 block_start, block_end, block_offset, blocks;
 	u8 *buffer;
 	int ret;
@@ -327,29 +328,6 @@ static const struct misc_ops rockchip_otp_ops = {
 	.read = rockchip_otp_read,
 };
 
-static int rockchip_otp_of_to_plat(struct udevice *dev)
-{
-	struct rockchip_otp_plat *plat = dev_get_plat(dev);
-
-	plat->base = dev_read_addr_ptr(dev);
-
-	return 0;
-}
-
-static int rockchip_otp_probe(struct udevice *dev)
-{
-	struct rockchip_otp_data *data;
-
-	data = (struct rockchip_otp_data *)dev_get_driver_data(dev);
-	if (!data)
-		return -EINVAL;
-
-	if (data->init)
-		return data->init(dev);
-
-	return 0;
-}
-
 static const struct rockchip_otp_data px30_data = {
 	.read = rockchip_px30_otp_read,
 	.size = 0x40,
@@ -381,6 +359,30 @@ static const struct rockchip_otp_data rv1126_data = {
 	.size = 0x40,
 };
 
+static int rockchip_otp_of_to_plat(struct udevice *dev)
+{
+	struct rockchip_otp_plat *plat = dev_get_plat(dev);
+
+	plat->base = dev_read_addr_ptr(dev);
+	plat->data = (const struct rockchip_otp_data *)dev_get_driver_data(dev);
+
+	return 0;
+}
+
+static int rockchip_otp_probe(struct udevice *dev)
+{
+	struct rockchip_otp_plat *plat = dev_get_plat(dev);
+	const struct rockchip_otp_data *data = plat->data;
+
+	if (!data)
+		return -EINVAL;
+
+	if (data->init)
+		return data->init(dev);
+
+	return 0;
+}
+
 static const struct udevice_id rockchip_otp_ids[] = {
 	{
 		.compatible = "rockchip,px30-otp",
-- 
2.53.1

