Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72645606A31F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jjy5smG0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt1bKadc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3CAD880D5B;
	Mon, 14 Dec 2026 22:24:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XoDyqlOmcvkX; Mon, 14 Dec 2026 22:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0751D80D3C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797287039;
	b=ZXtASHl4SdQyb5WWdaXLnchPAbGYD2ue53/GlASQbWkLnjW/QTiciIPtvShi2d2ztzNJ
	 ouUmy+Euq5IwJi9PaYSUksJf1rC2Pjj/QtG+XwqqKKBUX6gcrPW8ZMsiPk9uaUNyyIHAb
	 yfXUo1eCUa++9ZdwMhxbaHFIGEQDILC4k8gdtwv8TI28oS9LIntYXHc2fhxxyunuFHqba
	 qRKqhloX5IrV9JUdTpylhqkQrOCXnrmND0NVC8tGcyON2miOz9eZjCoJC28FeCwwCLeVR
	 1XZPyu+y7V4dT+3k96mYGmRPnHbO+C3d7mlVENqez96Ti+w+ilAqeHNmwMouw68Ae5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797287039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dpPLhlZrZJbd0KUbopUlj+0q6CJjF0q22r6HSUCwpnc=;
	b=hoNL+SxkAdMvxxa5tPk8L6/G+KbgTk3MBhSqyWzWitVQpq7zV5E1DyltI2FnTVNa6MzX
	 5uBHzerAlsvi1H07uiLeHV9Wj2DZ6aGqVOe53wsojPFgXRdSH13Q0SJEWjm2zVUfC4RKn
	 lTznXUmZbfs6YQdNUIsV7Sg1mefWuZUJUXUCXgWt1okjjNEopdIpqWkMyXp38nmZqXrXL
	 W/1wpuWqs/+0SuJ/BQ5h9gpDRPKIJWYSPsyj5uO1ztXRsEMpUTBzx/gcaempOWbX2pN0p
	 x4eecEjrfD2hh4IDFx9e4X1bLm5wkqwMXZN3Qe5NNvJ89aIwE3TFN2L37F+hrdoTpgA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt1bKadc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797287039;
	bh=dpPLhlZrZJbd0KUbopUlj+0q6CJjF0q22r6HSUCwpnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jjy5smG0wvMDA0svs1yJ5gHzDzibkdhvVw7r3bdyDQ3zxxACAIqP3SHfJGDWnn+jX
	 LT7uxP2gIKlvRNHvR6MuVpN9BPT9kTXO74Jj2DJQ8Dq4XQpLKDClVFnh8gkV8/MMPZ
	 A5WYpOEoeAUjV4eVaOIqeK271gtD5WxvyQPPVzw+Uw6DUzIQamXN6WwDBB+5bgzkKw
	 b9QONqqb1KBdGzZKyKdk/ZyS9gVV7ixe/ox26SbzAIBwUJABX+FdlYFdNcwg/flmIM
	 SvnajtewsS3BcskoEatNLfn2Thjm+2OBeZIJyNsjg3fWQf+N40w9gVerJ5P4QzVsv6
	 6UyayZIstzFvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0751D80D3C;
	Mon, 14 Dec 2026 22:23:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A2BA372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0C49980D44
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w0g9PZpc8VIz for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:34:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2BE1580D2D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Lt1bKadc
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2BE1580D2D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:34:41 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so17219535e9.0
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:34:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797273280; x=1797878080;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dpPLhlZrZJbd0KUbopUlj+0q6CJjF0q22r6HSUCwpnc=;
 b=Lt1bKadcHASaNloWCLNZROQv2nBHC2mvwMYGOkIlrLEtZ/Vwfb/a76gFpRoMV0veje
 CluseQR8mEYwHQg4cU5hdc6UqFCZ/ZCTBlRzj1qfFq5rJqRZ6aZFSCb4Ss3zKRmP0d0u
 mqwG/4byylV7hMlWQlh2C3qVQFIaEmQfNCh2F1J0/A7Yt6TaIHaHUO9c4HUeDggNZcFl
 blXD9OZ1skTwVCPkf4hZPPcoU8JSi5zP39jLCtc51TftS0Cpmn9odAkRrZLi/za+DjRP
 ehLNtvdbw4WRoVCSmmcMFRhfmtrkmrB+nFJ5WUHAG/v3x47WTXZDnCYuwClDR+YV4n0x
 Gjfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797273280; x=1797878080;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dpPLhlZrZJbd0KUbopUlj+0q6CJjF0q22r6HSUCwpnc=;
 b=tQkoq9bX8FIO1QURy2CHDVi28tzDDIog8gBM80m43xz9dxgG0XfvtUIIJyqcp+DLrp
 wiqrftejzlRh/LzuhihToRaspK9qewdlpTCjHVmLX5wL7T3pt0Ayb0z8rp+fhhzd80yb
 0Sm1yMVgKzc7kymUHxWq/fBGAmZmSewt2Lsjh41XwELeu+wu0hB3PZnmg5LKNffF1ntA
 USHLU2SR+qHTDw6+HH8Rnby36F9jiwCOED2AiMNq61rznL0tJREoqPiX1zKmMSk2JoPX
 zLu8VJOkCgQZN0LmcuMgW7ONaTW3XaWW5ZbhldGmGA3m8EYUSW5bRMa3IhwBoFYAiu6v
 L+HQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHo86HV3+MBw6fJzH1OBU0vbD5dPCZxSnnD1lVRXrF+PhA2Im7+rYbIlfqV71GR73B4Da9XfrU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8uEJrms74faot1nTmzELemHv2wnMMcbwibeJunU5ohwXes/M2E
 8KKTujdvpHOf+XFC8HyLMsRLiXtTezGTfwv/m0amph4iYuKHOwBZ17Z/
X-Gm-Gg: AZFdTZeFEgllgr2aB4Sk+MBdoaqpeTDA1WyeX6cdsLqYMhID58OavLjiEW/PeqBOtaB
 Bbp1alj8WHahLfxXPLS5OpKPlhx0y1C+iyomZ6Zm3dv20/y+0/y1DG6F+D9apZrb9GD6V3LjtM2
 g/9m7AhCoHm6vLDMwZjCgXdkmOErrF5UhGBJfywENOccBlHIh1f5WLFqTgodoX+uXeMyJo65vuQ
 7HzVGb5VHFaBkNjFFZ2DiS9mmiEF9X3r3KTXpoj0d4QT1P7XcAKFFH0ptx34MOnQPq3xQbm1jLf
 rBj8a+zdG4EISITERWpbhQs6ISd2TfE1eUQBrqbkH0DuUOCi2B+ZA/itAurqVAv/0Mp6SbUmf44
 xXEYCWvgaS7E0BmJhJD43D14iz0vLMX74Ul7lm8Ng9WwjqG66CawNB1gHv85Wc2aCFppMAp/dQu
 UYs83tqWfIuZGuokqJxFpiqnC6ueq/56PQ2FOkNRhYinSSqJHTt9K7rRSG43xPldxroTC7gFepF
 AKNlSzGEl9u8Zl0BB6M/PtXFDV1h52uvFECdLUpdCBdfrGZtt9Bxod31pEerJk9rZk9U+gcUSeu
 DCbkUjHFEiwcGgxV8vMWhiKhUzkZbqyz/o5+5AQa71hZEWZ0jXyaEWOb+HckQM/+qtntb0CsEJT
 SBMZc1k9Js3dBymtuzP9NT075iHLCpeb06AE=
X-Received: by 2002:a05:600c:6298:b0:4bc:1e19:74d2 with SMTP id
 5b1f17b1804b1-4bc368d8cd1mr129221575e9.35.1797273279923; 
 Mon, 14 Dec 2026 10:34:39 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it.
 [93.34.92.103]) by smtp.googlemail.com with ESMTPSA id
 5b1f17b1804b1-4bc27bf1a3asm216081365e9.1.2026.12.14.10.34.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:34:39 -0800 (PST)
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
 =?UTF-8?q?Jo=C3=A3o=20Loureiro?= <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Pranav Sanwal <pranav.sanwal@amd.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 Raymond Mao <raymondmaoca@gmail.com>, Vincent Jardin <vjardin@free.fr>,
 Ludwig Nussel <ludwig.nussel@siemens.com>,
 Carlo Caione <ccaione@baylibre.com>, Julien Masson <jmasson@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Tan Siewert <tan.siewert@9elements.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Yao Zi <me@ziyao.cc>,
 Kuan-Wei Chiu <visitorckw@gmail.com>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Charles Perry <charles.perry@microchip.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Ana Bobillo <anabobillo3@gmail.com>,
 Guillaume La Roque <glaroque@baylibre.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Martin Schwan <m.schwan@phytec.de>, u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>
Subject: [PATCH v13 04/10] misc: fw_loader: implement generic
 get_fw_loader_from_node()
Date: Mon, 14 Dec 2026 19:34:05 +0100
Message-ID: <20261214183418.1308958-5-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214183418.1308958-1-ansuelsmth@gmail.com>
References: <20261214183418.1308958-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 22:23:49 +0000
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

Implement a generic function to get a FW loader dev from a node.

There is currently only get_fs_loader() but that is limited to chosen
node and is limited only to FS loader.

Introduce get_fw_loader_from_node() that will parse the
"firmware-loader" from a specified node and will search and probe a
matching FW loader device, if found.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/misc/fw_loader/fw_loader-uclass.c | 24 +++++++++++++++++++++++
 include/fw_loader.h                       | 14 +++++++++++++
 2 files changed, 38 insertions(+)

diff --git a/drivers/misc/fw_loader/fw_loader-uclass.c b/drivers/misc/fw_loader/fw_loader-uclass.c
index fe4933e07700..a6097e2851bc 100644
--- a/drivers/misc/fw_loader/fw_loader-uclass.c
+++ b/drivers/misc/fw_loader/fw_loader-uclass.c
@@ -7,6 +7,8 @@
 #include <blk.h>
 #include <dm.h>
 #include <dm/device.h>
+#include <dm/device-internal.h>
+#include <dm/uclass.h>
 #include <env.h>
 #include <errno.h>
 #include <fw_loader.h>
@@ -135,6 +137,28 @@ UCLASS_DRIVER(fw_loader) = {
 	.per_device_auto = sizeof(struct firmware),
 };
 
+int get_fw_loader_from_node(ofnode node, struct udevice **dev)
+{
+	struct udevice *fw_dev;
+	int ret;
+
+	node = ofnode_parse_phandle(node, "firmware-loader", 0);
+	if (!ofnode_valid(node))
+		return -ENODEV;
+
+	ret = uclass_get_device_by_ofnode(UCLASS_FIRMWARE_LOADER,
+					  node, &fw_dev);
+	if (ret)
+		return ret;
+
+	ret = device_probe(fw_dev);
+	if (ret)
+		return ret;
+
+	*dev = fw_dev;
+	return 0;
+}
+
 /**
  * _request_firmware_prepare - Prepare firmware struct.
  *
diff --git a/include/fw_loader.h b/include/fw_loader.h
index 56f5e3be6195..99c47380a172 100644
--- a/include/fw_loader.h
+++ b/include/fw_loader.h
@@ -6,8 +6,22 @@
 #ifndef _FW_LOADER_H_
 #define _FW_LOADER_H_
 
+#include <dm/ofnode_decl.h>
+
 struct udevice;
 
+/**
+ * get_fw_loader_from_node - Get FW loader dev from @node.
+ *
+ * @node: ofnode where "firmware-loader" phandle is stored.
+ * @dev: pointer where to store the FW loader dev.
+ *
+ * Search and probe a matching FW loader device, if found.
+ *
+ * Return: Negative value if fail, 0 for successful.
+ */
+int get_fw_loader_from_node(ofnode node, struct udevice **dev);
+
 /**
  * request_firmware_into_buf - Load firmware into a previously allocated buffer.
  * @dev: An instance of a driver.
-- 
2.55.0

