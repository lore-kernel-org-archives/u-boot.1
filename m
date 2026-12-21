Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918C5606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pMoswIvU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQx7Po3E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 673BB405F8;
	Mon, 21 Dec 2026 10:01:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YOR-_6kHh5yf; Mon, 21 Dec 2026 10:01:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 807AA405F5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847293;
	b=lMWvbiiA2X6U8v11eNN4pJFW76erTTm98FW4pWeRcMAGHqwwc013qLyfazfgIMNpRQfz
	 LgDFYMwAu3jV87G+txhy8TwI2PsaMR1kkM9dn+flfAYDjZ2RBkWeS7WXyTk05UfciWO8/
	 qYlc74uRvk2JJYCLALgU1txMwjmBNyOzgPegs1V/y++tTeX8tc+hFtA3dOpfnBUTanzv1
	 5ERLMPTvnRCBoCQ23PHnOC02A03hypXdVvCaGbxcNormHAHLsWU5UJ64Cl2LwbGFdtvCP
	 ZtoxHAJ9CCbbVmF+O/NFUfB+1NYqjr5kZ7Nm4ZtyhiRmrDVtkMarJN14zH8/RJWFLDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ox+MGbV0A2uZXftW+xyJ99X3eGCtUc5QhbHfxsQiopM=;
	b=qpBdjSb7liOIgURh4ARji6TJxR9nQCdgKqYbnZryiFkkX51WNUAikiePRsNsBlOX3uhS
	 S5S8hLuZxlZ0ywY7emoTNHS2F4Ahaf8cGV/YZIm6TKK4D7rtd6wadK34Cp0nTMjLhI/Nw
	 KFT6n1kT6hYVbyOLAqLtFmyoPj5ztDJ2mQAW5o/W0HtZGUaE9vKPbCz13mSDrXxCcwhje
	 BAUz03SC1p2mFieTILh+wlPvo0Y2koB4WUY0ujwAwo2r0/n0qM7Kdff+uP0VJiC0sHkJq
	 txvZsr98237PtVwh6NZA7/Cd5POxVer4LRr3nakLNHPrgJOcOcAx4deehuJDbRGrP0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847293;
	bh=Ox+MGbV0A2uZXftW+xyJ99X3eGCtUc5QhbHfxsQiopM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pMoswIvUMdODb3pV6Ow1YvGm6mQBfNVKbXGXuGx3Nv7iy/nigtinwBgw91FS1heyW
	 EfBrGSUxEsNp4sqYiC6KMtoZ17EAMLcmqIaxdyVR+Dx/GZqNby2wscbmYO5V450Oq2
	 XfgaL5PZz3h+MSsw34UCtbiuhyAURnyMbeFDe9sQSaoSQ8AC6/9G+mAS9/lrULw6CX
	 Ga8Gfohopu88cPvgkzlFTv151GkPimdMpmT8GxOUCdvLHUVOzO/63P2s5TL9NWs9zF
	 kQvwTtPpjkH2gssSbhQsfSWHH6Sz/lJ71oTyDTN32mrIhFER7BHf0J0t32L4AQHCRU
	 q9KOKR4CTBNvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 807AA405F5;
	Mon, 21 Dec 2026 10:01:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 50626D3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 42B3D60622
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nh0eeV2une5I for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:29:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3C3AA60621
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qQx7Po3E
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3C3AA60621
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:29:53 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4ee4098b973so1254637f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 00:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797841792; x=1798446592;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ox+MGbV0A2uZXftW+xyJ99X3eGCtUc5QhbHfxsQiopM=;
 b=qQx7Po3EOLBMDsLTce6hSYHGj6LEXK4he5j0fyQBmRR8E/9NPTQ+LCq+DjFOH8INVc
 7vprxScOKCnK1mMQhHd43Qbvk+ua9DGiLLXPqXim0bxIfvWuFc+km8Eh949YJJ/bWU/z
 L76d17ploTqr9ac/fIDx/JYpGpsrrfdTpZXDZQrju080DB40rVzLCVVdHusJEHUvpYgC
 fEaGNzyYaJjGY2ULtc6mAh17UI81YTnQVODOPnVC/bwdAIfIrUmdgD6hGj3/oyvEFdb1
 7QB2W0sGWri2dqB520qqCdi5o72KK7oCbRuiwmorttob99RPqIpEefXE5qoXvEDFAkPm
 4Eqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797841792; x=1798446592;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ox+MGbV0A2uZXftW+xyJ99X3eGCtUc5QhbHfxsQiopM=;
 b=cbsFNEPWMk6GhdobGY8BtpwAUPNy9+oU/L1QFeEBgZifHVj4FItwAw1geieHvMl5E9
 z1emGE3ZC1vheGc7Fi73yoHQoTmijzseq2fKOLRJ3IN9d/cFVF4rFonsFdY20ELTGl3F
 0mdGpFecaNDjuTG26dFTJ4JdQC6GAwfWsFAVLWLhMZrR9KAyZ7XLLAwO87sR5u2cn6l7
 fE6x7slhqE+CSf4+YKxTm4lJY6Q4rtqZgA0dcXCxFJo6uydyb27UclE57SuE2ocztDsg
 +doJ62kXlh/woqFTC0SVFtGo5KuY7gm9Yo6OgJsG3WiUALcP5yXiF9oToFssBFkCfv4y
 0JpA==
X-Forwarded-Encrypted: i=1;
 AL+hErEOFSDf9K9H9ZsT83uugja8z4Xfu3hIyOchDMdRQY5t+skYhtzNZdXjYxXOSzwvqlMAH+NXO+Y=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF6GpJWZ4NL6LSnZ1Ojb0f1zkIcr6SlhVIeap8fmQllg/PC0KWz
 aJgL9rS8yh9liarRaP4tPKps8WdevMASU5PoTBTkiJ/ZSx4PMB0a2Ija
X-Gm-Gg: AZFdTZdUD8WKwpg0Cf3f2FIJ2Q7q24bSRxRyQUv+zW5PToxrHme3wOOdD9/zLQkCjxi
 2T4vNqFtxZ0/GMQFG1gUfd2vg++j/644B8hvl/+KJOjAOdQtoWKHn/ZOQvzDlsx7Lfs7vkYpejB
 4ZyP/03QK7lmFJubZEwKO53Bn7Wb4k7xLvoGX2EfMGQj03fYyPfFi0ScG69VDmdBeKlqFfYpehp
 jgQD5nboCDXwiW/i29HXNOdOCPXD/y/8MsRFYjauJBL9qv5xb1pg5RSHr1qnUiPnZQtqHkV+8Mz
 eKptiygWT4eUqaFUEaphcnet1iJbRPZqjkcqvTyTlFjltGSMRZC/oKe8CZMh3+r/yFy4gbqOmMk
 ZmDjypfIAHYXS9mOR3tP7LOWaEXRpwjio89g5OxDXrVBBwxMgCi25J4p9REEQ2zrs5ZjztK25xW
 l2dYtY3Lv4BLYt2ubeCsuKc+EOJok2cZyUJpTavg6RPFT6tX6V1amg6suxfahttOPQEmWLDbU4I
 TeuXtXf/ZL9w+C1VdQsWrQqmURgYd15cBTuKfBqIQHjWf9R71Q19M3BRkGU59b2PV8CQdC78jp4
 xw2bXnLGBnCIkr2nMqW+Uh/3QkVuOhUIGm6LklgyXO2jI+4roWiWqNoLrlQDG+ZTE7lOLMMAcpW
 hqYT0sbLinCG1Iww5bxQtOXlHmFwULlV6lY7PlkIDbYFOtgz5w96qevq591LU3bK3ZC6Ixy/pVS
 xUTC+Q2XOHWiivX4IKu1gjY0o=
X-Received: by 2002:a05:6000:2503:b0:4e4:c94:cee2 with SMTP id
 ffacd0b85a97d-4eef68da14emr9174423f8f.56.1797841791937; 
 Mon, 21 Dec 2026 00:29:51 -0800 (PST)
Received: from Ansuel-XPS24.localdomain
 (host-80-180-234-241.pool80180.interbusiness.it. [80.180.234.241])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm3733564f8f.42.2026.12.21.00.29.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 00:29:51 -0800 (PST)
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
Subject: [PATCH v14 06/10] misc: fw_loader: implement request_firmware_size()
 OP
Date: Mon, 21 Dec 2026 09:29:15 +0100
Message-ID: <20261221082921.77478-7-ansuelsmth@gmail.com>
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

It might be useful to get the firmware size before reading it to allocate
the correct size. This is needed for case where the firmware size change
across different firmware version and is not always the same. In such case
the only way to handle this scenario is to allocate a big-enough buffer to
read the firmware.

To better handle this, introduce the request_firmware_size() OP to get the
firmware size before reading it. This way proper buffer can be allocated
and dynamic firmware size can be better supported.

FS loader is updated to handle the new .get_size() handler.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/misc/fw_loader/fs_loader.c        | 28 +++++++++++++++++++++++
 drivers/misc/fw_loader/fw_loader-uclass.c | 19 +++++++++++++++
 drivers/misc/fw_loader/internal.h         |  7 ++++++
 include/fw_loader.h                       |  9 ++++++++
 4 files changed, 63 insertions(+)

diff --git a/drivers/misc/fw_loader/fs_loader.c b/drivers/misc/fw_loader/fs_loader.c
index d33c75b7257c..c3ccafec5b6d 100644
--- a/drivers/misc/fw_loader/fs_loader.c
+++ b/drivers/misc/fw_loader/fs_loader.c
@@ -192,8 +192,36 @@ out:
 	return ret;
 }
 
+/**
+ * fw_get_filesystem_firmware_size - get firmware size.
+ * @dev: An instance of a driver.
+ *
+ * Return: Size of firmware, negative value when error.
+ */
+static int fw_get_filesystem_firmware_size(struct udevice *dev)
+{
+	struct firmware *upriv = dev_get_uclass_priv(dev);
+	loff_t size;
+	int ret;
+
+	ret = fw_get_filesystem_mount(dev);
+	if (ret)
+		goto out;
+
+	ret = __fw_get_filesystem_firmware_size(dev, upriv->name, &size);
+	if (ret)
+		goto out;
+
+	ret = size;
+
+out:
+	fw_get_filesystem_release(dev);
+	return ret;
+}
+
 static const struct fw_loader_ops fs_loader_ops = {
 	.get_firmware = fw_get_filesystem_firmware,
+	.get_size = fw_get_filesystem_firmware_size,
 };
 
 static const struct udevice_id fs_loader_ids[] = {
diff --git a/drivers/misc/fw_loader/fw_loader-uclass.c b/drivers/misc/fw_loader/fw_loader-uclass.c
index a6097e2851bc..adb3398460b3 100644
--- a/drivers/misc/fw_loader/fw_loader-uclass.c
+++ b/drivers/misc/fw_loader/fw_loader-uclass.c
@@ -208,3 +208,22 @@ int request_firmware_into_buf(struct udevice *dev,
 
 	return ops->get_firmware(dev);
 }
+
+int request_firmware_size(struct udevice *dev, const char *name)
+{
+	const struct fw_loader_ops *ops;
+	int ret;
+
+	if (!dev)
+		return -EINVAL;
+
+	ret = _request_firmware_prepare(dev, name, NULL, 0, 0);
+	if (ret < 0) /* error */
+		return ret;
+
+	ops = fw_loader_get_ops(dev);
+	if (!ops->get_size)
+		return -EOPNOTSUPP;
+
+	return ops->get_size(dev);
+}
diff --git a/drivers/misc/fw_loader/internal.h b/drivers/misc/fw_loader/internal.h
index 9ff43e872554..1abe7504a81e 100644
--- a/drivers/misc/fw_loader/internal.h
+++ b/drivers/misc/fw_loader/internal.h
@@ -32,6 +32,13 @@ struct fw_loader_ops {
 	 * @dev:	Firmware Loader device to read firmware from
 	 */
 	int (*get_firmware)(struct udevice *dev);
+
+	/**
+	 * get_size() - get firmware size from Firmware Loader driver
+	 *
+	 * @dev:	Firmware Loader device to get firmware size from
+	 */
+	int (*get_size)(struct udevice *dev);
 };
 
 #define fw_loader_get_ops(dev)	((const struct fw_loader_ops *)(dev)->driver->ops)
diff --git a/include/fw_loader.h b/include/fw_loader.h
index 99c47380a172..01f242dcbefd 100644
--- a/include/fw_loader.h
+++ b/include/fw_loader.h
@@ -38,6 +38,15 @@ int request_firmware_into_buf(struct udevice *dev,
 			      const char *name,
 			      void *buf, size_t size, u32 offset);
 
+/**
+ * request_firmware_size - Get firmware size.
+ * @dev: An instance of a driver.
+ * @name: Name of firmware file.
+ *
+ * Return: Size of firmware, negative value when error.
+ */
+int request_firmware_size(struct udevice *dev, const char *name);
+
 /**
  * request_firmware_into_buf_via_script() -
  * Load firmware using a U-Boot script and copy to buffer
-- 
2.55.0

