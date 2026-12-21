Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A0C606A332
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BWeIDFUX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U/JWUZCC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 85496605F1;
	Mon, 21 Dec 2026 10:01:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Af11xYHJMlJw; Mon, 21 Dec 2026 10:01:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D905060608
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847285;
	b=r/6M3nZM3/RfkaqWTKKjQ4HN6s033LJQSnjfY7DzesB8/Q/OosOoPZ8rZu6/9cuI+NJq
	 6KypsYwWc/2ihoeyZGwc4tlcxOA13G7kCZL/hCzKu6O3671VkhNArshfu3ZWEfyxjHKwx
	 pBgPPjS8jgkuEvgMvD/hnsgZTHrAOri6WpptIpr6/y/8l4Epav8Eo4NEChoj6h9PMjAMA
	 3hNb76VGSPTDMlANhrIJoDXyl84p7/Rg7Uuyx+cdipUiK9YRlMnkA5MsKgE3Wz0XFavEh
	 b/4rtnLtQA2Jk1rBQRcbmp5BTIMyHSiacnllBxeKmx0yHy/32oWLWulSZ4vDvdFVE6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vkJk7N8vV6ohOYNDBejWQUzNkOhhQkLAYQwDGmNSz+E=;
	b=hq3EOa0Np/Q89/YckPIzG3yxzXovovdH3Uob4bY2wOu32nWU4CZQQR0JPSWPxeWO2Oy2
	 x8WAPBULBHBcO96pSB5l/5rNkDaFMDwBMKP+bQBV7mUbSHQ1LYWdCXNrv5+qev+c818Ux
	 kkBEh2Hq0PCzfALzDAIMQe3ztTD26sGlAqmpQJ1rC7j2SWVAtyaTL4/D8Ss40fuvLh7aL
	 67dQziyvjmQd+J30qnVjVAP6dqTNwfpJUw7ywVSOd0LledHeXK71M6Y7yC7QRyjdv1JvR
	 AeA3bnEk+D1owLwLAPB1h4AK14CO+PwvW9I4XJtgpMRgAD6XoIosaB6AhiWzJXSzoWQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847285;
	bh=vkJk7N8vV6ohOYNDBejWQUzNkOhhQkLAYQwDGmNSz+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BWeIDFUXvTYKy1nckYV2+WuI9hAYf1uet5VjyFbHtI/SeAO+aKRrBKoT4Y7PgbPES
	 7pIDordfgl0KgwTRq4n29ZiXriT79W9iTtom4LA6SwOyZyk19QidlnIV6irYQCnooR
	 NiWJMJ9tkLqwwdmLqIRMPq7CbTmwGwcPxlQqC/ktxdQcvGsbTQ6xxkaMl7hRBPNWLb
	 J6og1/sOqHHyLVdkLbyYAIpzCHSEwZRzYP3Af+hfa7bw/Owscu60/YYsnLnVUcAaEF
	 jB2coe6VeW7XCLHFDNg/yZQ8sy/1oaIXgnn+bzSm9Ckc128leQ6ZXqyca1tXMgnFZn
	 QUQgs1CzXvPaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D905060608;
	Mon, 21 Dec 2026 10:01:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BDB7DA6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4989D40560
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q65nLOQvp8Cq for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3997E40557
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=U/JWUZCC
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3997E40557
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:37 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4efce145bdbso486198f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797841776; x=1798446576;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vkJk7N8vV6ohOYNDBejWQUzNkOhhQkLAYQwDGmNSz+E=;
 b=U/JWUZCC6QnyWHTU9hLl35UbSqrx+sP9RsgphbpdvXT1QNS9SgDQ/R0WrnZjI7eycb
 g/vmWzYkZjpMuwjZBpw1f1IMk6pOdxygUopog0JYZiCqUOVwjJkrqKDwXeLrhmQclbTW
 pmaqp4jaB4zEWSzG21RH1LcL//fQzT9rxWuBbWgzuOtgLpkbSUwDda6yTcKcHw0P5wLI
 lHcEypD6LThPazILVdQOfnF9WqzT8uYyplLxqNQDMjkOMGgUY0h+8gZXwtVGmKtwkflO
 ljialW8LXmQJ28DOEQUWpDRbiApGtyS+TxTEkLqelSphrHIdVYWkP7WaNJ9UZlPk89Gm
 lTKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797841776; x=1798446576;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vkJk7N8vV6ohOYNDBejWQUzNkOhhQkLAYQwDGmNSz+E=;
 b=R9Xr96d8RZcgQSOBVfl+PpHcKffPOmGCokf2cUKSzxFg16djF5Dn9RMEBWYuDq3ZYp
 FnOSWKK6Wi0kib1y8ExHeI6DWFrIl3/IHLKFi9fYIt8K3jMg9J0hIUC6LRqMvmZT/kvx
 9yI3GEhuvO0MjFu0FsT/ThfuqpG+TvicpxH5do4gwtVcM2Ui8uKtSx858ldx9znN5l4P
 vSC8bSVSAx/IrEu4q05p2OdJsth4PterfAWmVnul5punjUOiu5ffhRvtQMgUlqEkjFDL
 P/mw33hYuixAf0zDHOhZvVyQ8gB41OOs2YU7cSciRX84oi+n3Z+CPKbeWtt6exxMwgnT
 9HLA==
X-Forwarded-Encrypted: i=1;
 AL+hErFvtg2xVWmgYIlBrA/aR22BnB24krGB3FGugNsfdt8Pkq9O0VqIkVHPzhFTOIyDIzMDmfOPfQA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHfVheW9mEfsrutV3mfyWXoDA8DfaXZVWodNiXe8XtYjsCfOFCE
 z+gBUnvkzjBDdQFClHRsx3Z19xz4Oa6OJ4HERyE99PiDvT298p5K3Vxo
X-Gm-Gg: AZFdTZcUX6LX8N0/safxv4wdquq5oAA3mcHigWBVmS0qsFHW3GfNoNRY+DRlNkFIoIK
 4Dmoz6Lcdhrkk8fQNmFGp/jdUJetGTI+JaBgr8unBedR2M8CgfktfuBPQ2pIYqPJvEsRiawori6
 0sDUYVWxlq5wukPMMCInhAB20yMtiUxDdH8R0XJh+iTXRkGj/7GqyLjBqBTIjxrYQDhc5j1PdGD
 6CXP0xlzroFz6odOX0reKyi/rtBJlGecrsDbWHLDIp1XOm30/cOfwdQ1r4FugM5HUILXvXOBB21
 DwXlIlsWKLR1YMg1bD2HamIhvFWh00nslZl5kSUUx0756nCbnZPC0h4SDjRaLL5q5qnosd4vRZr
 zVc8AptcKvSKmZn5jWHmMtLMOlmmjugzubdFvzBAamQFFkbit8aF7e0Ikeh/iJXua2hEVMEVnpt
 1xHp1E3MVYAvuY3b8w2PDmA/SCycyRQNeo0vQ3ybAHEBL9/KaVfPtXaKZugV6x1V4nvCG+IcP3W
 vmXILHP4JgATc+YkOEKBMWAEkjHU+gkOSGsA74ivAbG9q3WORBfCNg5YmscLr3lO1eJypdB9csu
 wnppBmlaVdgKA6XgrCLzKkrfDpvoR092HVM35/NFsVieNH02NMf4Gbnty1eO8ztrJ06vAGmPvRY
 ROOg0hj6lpy+GPqWDdNpJbYs/DlQFEZyIR6Kb+Gfbpgi8I5XiqQAbV0QCi7UJTQibLXRieQ9vf8
 5IzA==
X-Received: by 2002:a05:6000:2c0e:b0:4eb:67e3:f272 with SMTP id
 ffacd0b85a97d-4eee1dc785dmr11560604f8f.36.1797841775728; 
 Mon, 21 Dec 2026 00:29:35 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm3733564f8f.42.2026.12.21.00.29.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:29:35 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>, Peng Fan <peng.fan@nxp.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Ye Li <ye.li@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 "Maxin B. John" <maxin.john@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Charles Perry <charles.perry@microchip.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>
Subject: [PATCH v14 01/10] misc: fs_loader: fix ubifs not unmounted on
 dev_get_priv error
Date: Mon, 21 Dec 2026 09:29:10 +0100
Message-ID: <20261221082921.77478-2-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221082921.77478-1-ansuelsmth@gmail.com>
References: <20261221082921.77478-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:01:21 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When dev_get_priv errors out, the ubifs is not umounted (if used).

Correctly handle this handle condition and while at it also return -EINVAL
instead of -ENOMEM as a better error since no memory is allocated but is
actually an invalid scenario for fw_get_filesystem_firmware().

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
Reviewed-by: Simon Glass <sjg@chromium.org>
Reviewed-by: Neha Malcom Francis <n-francis@ti.com>
---
 drivers/misc/fs_loader.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/misc/fs_loader.c b/drivers/misc/fs_loader.c
index 293db94dd296..f6c3ca573098 100644
--- a/drivers/misc/fs_loader.c
+++ b/drivers/misc/fs_loader.c
@@ -196,8 +196,10 @@ static int fw_get_filesystem_firmware(struct udevice *dev)
 
 	struct firmware *firmwarep = dev_get_priv(dev);
 
-	if (!firmwarep)
-		return -ENOMEM;
+	if (!firmwarep) {
+		ret = -EINVAL;
+		goto out;
+	}
 
 	if (plat->data_type == DATA_FS)
 		ret = fs_read(firmwarep->name,
-- 
2.55.0

