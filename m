Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86AC606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MWeAfZdK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZiUGLJ9e
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 728B840758;
	Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id igz0vZNXJHWA; Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A85940725
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663440;
	b=Ji3GkuOG1Lc/rmlLXNER+CvhpPz9cDoHuy190aac2iRmJdb8erptb8OdCvRuE3A6/YMU
	 oTXDIurx3kv8/vUINgtfpgE+QpQyAxk5wHJKr/o5l2R/5myN5wILoQ9AZMOlY8Z5DH8il
	 KDMdcTxQHlSd4KMnwncKU3rRbtXPQeF5dkEzqiwbZh9hCpv2heMj0dr2qJOJX30//vq6G
	 ouor3orZgztazHfi6np+fH+AglWcwbk0JESV/GtnJ9n6lx2GriPUAecvg2MyyIYnCRT+u
	 A8L9HV//qqAF/E9LSLcGyyOAHOmFvaU+Oz4NTHne5xYMU5UREHZ8z0NKIobto59LnNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
	b=o2eJzYZp1PizWND1btiVcxO/RqCU9sGIP1JsTBnustXTAaI/u10uwea6N40N8BkbLlU0
	 +ZorsSHw/nd6zbOEksFBdioZFxgY9Zd1y3MHH/Hf5qDes3U/TJooiRRhtqPs3YqsJbLCM
	 ojkKR7mQBF5G52pEN9nkFJVVDpoU/kENkWI05ttm0eDuek0YGBpfD/FZl+Vou9xgiRYV8
	 lzHftCkCDEBLVao6MUqbQA+NvHgcdgNY0dMfQzp+X7kG6gyy9/F504CiKrpE+pvyvEOIw
	 YQn5yQFEqxvEIccSJq/WW3P5vOsGIaNZZdaLPDxGnje9CWzYZk8WEr/nkN0N1E742gw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663440;
	bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MWeAfZdKaOrfmz+EsTTkYuU14Vgzw5+2OzfXs0orPnKzJbjtxtUKYJzbVcZyoWzaG
	 kiRgY6QJa7PxcdauORa2cyiSK5dWK8gN3G5gNI1dbGFaB4Xj1ATX/wer/uGlotn6HS
	 +tW0Mxm5qKuiJGks6s1d/zlHft6Lk8CkoQh/bdAnCp/2VeKp7pC57Wq6gmVLUD3BpL
	 UtKFqMwFKwd5TC4WSaCk/gQpXB7AA9TgLbzXoeI4Bh9sMxymBIo90IIGt24XoTzi8B
	 ORHrUak+dNRFzxpOQMHfeUs3V0f43ibGD+aopw1QpePFxmXL3eAKM72k/GsBdwMFRj
	 kkbudTouwvxzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A85940725;
	Mon,  7 Dec 2026 17:10:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E0D65158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D1F9860715
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GX-emZoJ4_YN for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A02946070F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZiUGLJ9e
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A02946070F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:37 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso34964825e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663435; x=1797268235;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
 b=ZiUGLJ9e7rPHwgjCEah1Sma1OLwDWU9CPrUFkmA/ITMUAnd5FKlY7JU10dxMcEcN6o
 CpeQFssn4y1Ze8yga07TDQ67NIsCLEeaCx9WWs7p9Ma5jxr/IqTbPMuIbLURqGWIu5t6
 yCDv6IdVVEVRcaKwPf6UDGOth0MOAOxCYCTOf7jsbwIdebtxFMoATzpUF+HPAOOrFyLF
 +BNnMv96UJHr6YtyajtoC4KsKR2/L0YDEzjuGWgGh2Tidp84WAKXOeZjh1HRmo1MXLLX
 HrRt5b7z87bQaAOSlSTx0RoQl2jR3fsDdMqnqbq06hUxIg9JDiIX/tPdIu8joJgkfVmD
 6FkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663435; x=1797268235;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VmE57Y6OdKZwneFfLjfQorP4XBj2Osxkwhz5XLwBVV0=;
 b=tbA7hq71qr4r5zSLsN+NrmR+uBapO1GbGizhrIOyKqfC8w17ffVB7gV/ZnP5NPR4tQ
 /jwUC6IeYH5/pH4IzfahYEv46U6Au7tEJtsppQ3RPnaNvKb5VPgkzfnuB7/ij8wRkdi+
 Qz94PXoTage/9St225KffnnFGghgy6sZaZFfO8ocS93aNJYJtWk1CR/v1vybSnmR4Ttd
 ollRnJpxIyk+gulR/ysx5cLERUt+CcUBPjNO/6F6rPlz1ecCnpfTTwDt+YnRyt5wa0W4
 bDoE81qHbHl074C1n82g5p/mzmJZf4VZg59bRHSGixfyGWouFDMaB/ykr6qPYsPZBCzY
 jsHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE/PSZPSZ2gzMRzlmUk/IQP5j0jSsz4d3DXoxQZclODYtJ9ULSLhjTKxibcGJZTL5xCjQwOAWw=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8UdRu+mmnPwwOcd484Sg2SqcPkg63TfQs1RkqVBzE+geVc7cW0
 JuBIa0LVL8ER+1uUH/jVD+mAh65nNMhFBye8jW6gl4AhNFYoRiSw1uvR
X-Gm-Gg: AZFdTZdABcusNOC5ursdWx+QvgIThzDNDQv72erCuBkowhNLzsQ9/ZgFe6P82D2j2i4
 5+1dKa/g8aWdaPY5U/BwfksDiyTIWijwisoKiA0YvH/RWBoI1wkIlycToLW6zOMH1S2P9cqetSh
 xwMt3tc3c8ciB6hZQWtd2Kl42qbJ3F8tag2DMIFFQyQo1R1vCMORQ+2191Q54fwoK6U706zJi+o
 GsYMIbNKssqR7WysGnbnIl4pNgDO0DA6daJY22AnP8ZTXpbp/zjP6SuMN/1kux0bJ9rS57yenaL
 857oHrIPd0lG5h0niqBecIARNbcmlqXglmknjzYOBH1XEBm9zsXe1ThSJ7cPZQfU1F4zJEwzkGV
 YiLaJYTcNPWglJyoOPScYOpyfBsptPXrfsTg16mKvknQ57ClrcO08ZVFFyH6UNOEud1BwHafEm6
 CGVF2YjGtdOahPvhqzUvkun8gjVlcyCDiyk9mBJWSKgoq4rYpxKE5yLAgG3Ymt20C4Je91I1Qjc
 EoVW+aedYwfN5XeyZWUvzXArn+/U6FAKt8FHmOcNS+p1UpZpLQupE2zPYKrLfz+8HgVUDzNja/H
 t7aThSe1LBQit8/Vx8FMMu1CFiauVD4ugr7+
X-Received: by 2002:a05:600c:4444:b0:4bb:b378:a003 with SMTP id
 5b1f17b1804b1-4bbeb6fcca4mr237166365e9.2.1796663435223; 
 Mon, 07 Dec 2026 09:10:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v3 4/9] serial: lpuart: take the ipg clock on the VF610
Date: Mon,  7 Dec 2026 18:10:24 +0100
Message-ID: <20261207171029.3605814-5-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207171029.3605814-1-mehmet.fide@gmail.com>
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The VF610 device tree names the LPUART clock "ipg", not "per", so with
CONFIG_CLK the baud rate is never set. Use "ipg" on the VF610 as well.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
---
 drivers/serial/serial_lpuart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/serial/serial_lpuart.c b/drivers/serial/serial_lpuart.c
index 00de1926023..e9e917c2335 100644
--- a/drivers/serial/serial_lpuart.c
+++ b/drivers/serial/serial_lpuart.c
@@ -111,7 +111,7 @@ static int get_lpuart_clk_rate(struct udevice *dev, u32 *clk_rate)
 	int ret;
 	char *name;
 
-	if (plat->devtype == DEV_MX7ULP)
+	if (plat->devtype == DEV_MX7ULP || plat->devtype == DEV_VF610)
 		name = "ipg";
 	else
 		name = "per";
-- 
2.56.0

