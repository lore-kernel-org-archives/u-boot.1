Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4428F606A324
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qesRA+fk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNnKyHXP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D08994067D;
	Mon,  7 Dec 2026 13:15:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LwaUaSTNoCJe; Mon,  7 Dec 2026 13:15:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5CD44068B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649302;
	b=itLK/yAhq+0fnRvOYElZOg4zrtJjvNYN+05jZs2rvDnIiQLaO7ZHtYcTZ9u4Vyi3bLWc
	 3tcif9wkrbYAQVGQ35kV/RXBF7ZcXP5Hgv0+vaDhTtwqxowOURoniUKgC7Z+tExbMlzc3
	 uPsf4Df1Rzj8zvYi8b6qrlPXZEQr0O5rYpLup81MYGIigq4GjJhcf2QuJb1ylQXE8arVr
	 xzN3MLZCEu0MWtGfgXDuxC/OcpOLOJyM9hh23x6enV/7nIs9XWJC1QmMGtL/Kf24Qk3oZ
	 ZczoaOTPwROzzFYksIIAkbBZ/y+/mV59dAnyIhnnYepPaPIpnwxuWnlmkvHY4G9CTrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649302;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=WVEsHdEz1d5tx/m/7PDMzQvp2OJ4uzHGnuHKQzBybMo=;
	b=KfiBEo/7X61oOszM36LK0DfyBnawFkU9xDa5JQ2oOFwu+yjjXBvHtnuNKPm5t3SBol1I
	 1tso+tFk4CzI0Xvw9wauJf2C9IToSvvz/h9gduZC8r5Tqv9S/5rGUYdgs1VI7LeutFWc3
	 2WxiOf1hdTspVduacKp3nIIOH9THas1AP/rkQ5wUskXiEikxVTCZLTrhSyVyvJwIQ5g3G
	 dML8fn28Qhh9vCPjWGUnrX6zoY6FyCS9oYXsRD7Gt4wnb6alQ0a3IwzoHLvZsOjJDQag1
	 hICIf3Mgo8uOoJyTaNKq4Co7TD70/2Ixf95bR3Uf59deNFTudzdFVoTT5Y10czm+WHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WNnKyHXP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649302;
	bh=WVEsHdEz1d5tx/m/7PDMzQvp2OJ4uzHGnuHKQzBybMo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=qesRA+fkGubqevHXTTzKlD0FVfiWczqyxzmE+iGNZofMq5XIh8vY5Y3EiC/n30EM2
	 qj0tSXOETfAWK1clEVxHmdWkpPSxyiTBa7irxkoSRK0qtaQQbgg3OxOKGtubwelem6
	 FDgQWGvu4XZrQqkq6l/B/H8uwCe8ANJJ541EABS6jFhOQpbHGAmstAsiVBWgi24bri
	 nTRrsAKLEmLEJ1BgKQ/pwGyiS3uANVpUppi7xMnw/F5mV8IoL5BE1i0QCzGJhRihCt
	 f5hCOVFgEleHwysckKXgfsyF0sxEyC+JehQzJUcwc7qgHMJq8ozzMvDDqd7ynDeudv
	 W/HT2f/HogRCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A5CD44068B;
	Mon,  7 Dec 2026 13:15:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CC7F7325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B34BA40534
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kP7BAg5ZS0uA for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 19:14:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E1F684053C
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=WNnKyHXP
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E1F684053C
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:14:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 99A9260207;
 Sun,  6 Dec 2026 19:14:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id DD8B41F00A07;
 Sun,  6 Dec 2026 19:14:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796584461;
 bh=WVEsHdEz1d5tx/m/7PDMzQvp2OJ4uzHGnuHKQzBybMo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=WNnKyHXPpz1EB34fl2PIkI6XPRAisC1YcFuzQNJlkWl+f2w4HUhOt4166ALpJ4dc8
 dI8jM9/iAimRl0Kzq1hIBqpCewbr8P+J5xL9BlKHgqAgXQvYilBr4yZjELCdjyGZMQ
 iZwCJqqDAJGbJuEd+oaV2f4kohEPIJ8PXVJb5hK4FNFfbK6HnhBv33NemY4N3rdRbM
 Z0UVOEEL8VtEgSFqsSlow3XZpSOwkIXCsU7gVDZ0OiAL7TjkREZhGCn6Y2v59K8HdU
 UZ8e4in5iyhySCisGHAcid3qADd3QyX8X/tmIjEDFOhXcqJSuU45c79RaSuxEYp1Iv
 YoGXSIObAQFNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6A4585087E;
 Sun,  6 Dec 2026 19:14:20 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 20:12:47 +0100
Subject: [PATCH 2/2] button: qcom-pmic: resolve linux,code labels during bind
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-qcom-pie-button-fixes-v1-2-b03b055d3792@gmail.com>
References: <20261206-qcom-pie-button-fixes-v1-0-b03b055d3792@gmail.com>
In-Reply-To: <20261206-qcom-pie-button-fixes-v1-0-b03b055d3792@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796584459; l=1557;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=RFLMcCBnonqfLefEzMCY9eSqeppfCWXtW/Ff74k+6j8=;
 b=qTHOVFUfze7MiWQ2By5QX92s/0dxOsNyi2OCc/obeWN3T7SP3V/cA6T/HkJqV+Tne+UAEHJOB
 St7vTfwrK4XANGDjkYGh6iLbIQ9B4U6l5jayA00un/isaon2SPKM+h2
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

button_qcom_pmic_bind() sets uc_plat->label from btn_data->label,
which defaults to "Volume Down" for resin nodes. qcom_pwrkey_probe()
later updates the label from the node's linux,code property, but
button_get_by_label() matches uc_plat->label before probing the device.

On boards where resin is wired to KEY_VOLUMEUP, button_get_by_label()
cannot find "Volume Up" until the device has already been probed.
Check linux,code during bind so Volume Up and Volume Down labels are
accurate before probe.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 drivers/button/button-qcom-pmic.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/button/button-qcom-pmic.c b/drivers/button/button-qcom-pmic.c
index b823490d..0e69e112 100644
--- a/drivers/button/button-qcom-pmic.c
+++ b/drivers/button/button-qcom-pmic.c
@@ -184,6 +184,7 @@ static int button_qcom_pmic_bind(struct udevice *parent)
 		const struct qcom_pmic_btn_data *btn_data;
 		struct button_uc_plat *uc_plat;
 		const char *label;
+		u32 code;
 
 		if (!ofnode_is_enabled(node))
 			continue;
@@ -205,6 +206,16 @@ static int button_qcom_pmic_bind(struct udevice *parent)
 		}
 		uc_plat = dev_get_uclass_plat(dev);
 		uc_plat->label = btn_data->label;
+		if (!ofnode_read_u32(node, "linux,code", &code)) {
+			switch (code) {
+			case KEY_VOLUMEDOWN:
+				uc_plat->label = "Volume Down";
+				break;
+			case KEY_VOLUMEUP:
+				uc_plat->label = "Volume Up";
+				break;
+			}
+		}
 	}
 
 	return 0;

-- 
2.56.1


