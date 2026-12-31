Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8008606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 05:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oVTGOJG9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SK7N5mUJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 327A280B7F;
	Thu, 31 Dec 2026 05:29:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IAEUfr2UoUZJ; Thu, 31 Dec 2026 05:29:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5BCA780B22
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798694990;
	b=KkksXDQLRN/pbkkVXiNKdMkwYZ3ft1h4hFJK6tABwZ7KeBn9Jj/XARLBYAcdcMAbaqnB
	 z88b8s0gTv11Xo6pPV68Z+h4xR0x2fMpqVPNfg99xUrhk6DRrjbZNUOI7CVxw/sFA2JQ/
	 K74R9v8NV7TE19xzgvFZe3w8bAPsCQxV0urlvf+Zg3N4Vs2FZh8f3eTmm/AWe3x7emBb6
	 d/nZ2yf45a9JO5IMxPUGqGSkNYECQgrXNNF3IB1+D5MLKd85aMHtf84DwrsPvELtsFimI
	 rAfMWghPgWaG0IXWUjciSDMXWb381lJCQH8LIPsitXiDbBdoVbN5xmpBSVLIrLbep8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798694990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=cdpFagEYnToZVlCsFT99N8RnM7H/daQNdpMgnikbnM4=;
	b=K/l2CR3n5MiSZ5uEAq+7ZPV4wV5pyUAb2CSLHcmZYD2RyecGOMIvsYJNeh/TJ8mUMK7z
	 2GEnt0HG1tX1dL6Cu9OM0JDgmeA/rhP+N2oeY7cEOvrXNN80N+WW0sdeojvaZmkuaoTEq
	 Lhd/t5TQBps95/ri8Xb28C7fT7E6Si/R7Lppyf8MPr3MtGwNqS1ultGLUS0/CVwy1Ddmy
	 cn8sCpxbeLFsASqT3bLENJlNgT8ZOI1imx0d61iC1X/I9Hq3SjAwZ9M5A9x1MJA7NB8i+
	 GCiVse6NgJ+9uvLwM2DOEpqsOkQcWexkV9OwwDdUBwOiPLFgHwKuDf5wOTCSRrNpxpg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798694990;
	bh=cdpFagEYnToZVlCsFT99N8RnM7H/daQNdpMgnikbnM4=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=oVTGOJG953zyQwQgkKogFrhZ9vLCeIzvILf/+ho+u8copO2WbmlORb4OlZg4yQnum
	 wrhmVIJkAephBiBrUVayIQMA/+R+vSZ4zzwsTtnBKBwBkmIyBsMXQnab3jq/fu2NrC
	 gUL+JKKuwvkI+w/wv+ey4tS73vpj2Dtuej4mUjIlLSZdtmKsFQyvrXMhIOpUX5kagl
	 5hO9kCaZNTNAgBBGDqbKv1Vq30Uk8y0Gy8R3aHrhOt2TJaWKgxeBUEwuuIkl2mdSXI
	 Aj0LckPAoF0grAofck2k8QV9HQEPxAzXCVhAR85Kx7DYdIIfozKOyJ9fOU2Sr1c3JO
	 9f/gbXFPcGjCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BCA780B22;
	Thu, 31 Dec 2026 05:29:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7ECF1D7
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:29:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 707E860702
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:29:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h8MhmE50g04n for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 05:29:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7E205606BD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1036"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com;
 envelope-from=nathbappai@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=SK7N5mUJ
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com
 [IPv6:2607:f8b0:4864:20::1036])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7E205606BD
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 05:29:47 +0000 (UTC)
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3bbce259cf9so3926254a91.1
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 21:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798694987; x=1799299787;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cdpFagEYnToZVlCsFT99N8RnM7H/daQNdpMgnikbnM4=;
 b=SK7N5mUJUhYv3fWRYuJSwZUTY1IrokoabC5Ty2x+M0RtBtpUo6Wqrr7Gyn5V66Tzc6
 sDR1mRCspGArvo2cl+C0DYUM/SDTbh+hRLtZiHMlekEMxrEA7wLFW5eBpWZ3NFWVYHPk
 rI9djkPMTvaufEQgLWRwcuS/8c0+eTfAc5xOcxoc5vcaKs4hn4bCg0AQ5COpAXMIYUrz
 D9VRqDMUkbCUeV4vMjBrk2L1Yqrp08GOOQWUa9UGiWzVfL5fce0peKFVJC2kBkuA/3ir
 F83G0z9lxLOGk/AVPA9Lt3S2Yu65EG2HuIsglQ8zRi2g9Yc1biBToeW3zzWEsvVDX6zE
 S6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798694987; x=1799299787;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=cdpFagEYnToZVlCsFT99N8RnM7H/daQNdpMgnikbnM4=;
 b=ZWZxtDHv19EslXJ2bycl/WS3fjLuCbnEkYetlj4X7yfLWQH380QkVbk+gphiZ/rLyw
 arAew1idO4wuJSt79zXZxzXsslrJoUguMPSRCCrXnM+V4yL5fdTAKf6wwirFqkdGOMQx
 AE78jJvgl1F36FnFpFJXnizoBnDuGwEdVz94NfbEbtKhMQkg2OOH+NIHI7j08KtLnpGH
 M4Aqdm0RM+ePyxXiUEuqSyT2lE/BDzbxl9S2Tg4avBEUXQwPu8NRpfPyCxpAeMgBJyUL
 zy2k/ey236aOaPRoklv9yK+Q56wOyh3Tn5kmRgaphENXFJQpHCIF18WwvB9MYQ+i6qlY
 BqHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEH0UBlTLeGfNl0ogOUYO4tjygqEHlnDektdxgAyG7Kc2hNrABmOdU6URb/Et3kd4rRRh/imGA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHW4aeG4a402m8yBco84ojIEv/zZV+deH+lxzUbmweoan1wC3m5
 7K6crCBWL4pg+TpRuRQx6wJgE0WNVf4x2aBOnF8q1e1IeFo1u7lywKG1
X-Gm-Gg: AZFdTZdlHOhEK7qyCRMhohRW6RhjZ4Rqb0BzH579mce0e9Hyta7PbKsFgzlsvFdLEmd
 nq2K4WaBTRr1iMKr3t9reAf6XTTw3UVY5rLjGYU6JDSKUxmktwY3QkQWJuJMQDk/uFzqoDv7wGE
 AW91t4Q7zR70BARWrMqLWa5jBguLFQijG50UXsM5sAO58kudBJS2bYflMMkrf/36Sj4AeC1WHPd
 HfLcHQ1NZoLCD4gORHZlbFuRGbTQnD6wOnKxh0hHhrMHW2BpsPD8suTekpZHoMXOssj43BSFprD
 Q8vdfBqpt+gIdFX4MLjyK3xizHJbt/5FbuegAsuA4GIsCCbmD57P/m/KQIzgpjRcQnJN+MRLPzp
 H9Ezi2wmu992eWUlYmhYKhJgVrKpbhefLA8NR8Ei/jrwumHUnf3HxVTiO/iso8TrSmBuWoOlDll
 ObUFD9WaUD+8fkLtKYA/q+6LlIz3nsygGn/8hdupMalHjjXb3Dj/1if/vuqzF1gpgoKUdz2OQ3E
 zl3RtZo4VbVBxfh8VMYKYrtvwHHliQMM6zYTymsGEgU/9g4WuqDIxbnSoZ49ViE5YS3quwIcCOJ
 KktzRHGDXucTh1ome78kjfLtL6iObVs+G/OJWrXmF2bcybA0WnunOMhLpJM26WmP63Xo8UHc75G
 n0A==
X-Received: by 2002:a17:90b:1809:b0:3bb:7f58:fe1a with SMTP id
 98e67ed59e1d1-3bbada392c9mr17491679a91.26.1798694986905; 
 Wed, 30 Dec 2026 21:29:46 -0800 (PST)
Received: from [192.168.0.101] ([223.223.142.38])
 by smtp.googlemail.com with ESMTPSA id
 d2e1a72fcca58-8f24628b576sm26400994b3a.44.2026.12.30.21.29.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 21:29:46 -0800 (PST)
From: Biswapriyo Nath <nathbappai@gmail.com>
Date: Thu, 31 Dec 2026 05:29:38 +0000
Subject: [PATCH] phy: qcom: qusb2: Fix SM6115 init sequence
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-fix-sm6115-qusb2-v1-1-1fa99a4588fe@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2ND3bTMCt3iXDNDQ1PdwtLiJCNdS0tLwzRTy0TzlOQ0JaC2gqJUoBq
 wkdGxEH5xaVJWanIJyByl2loASyYF+3QAAAA=
X-Change-ID: 20261231-fix-sm6115-qusb2-9991f59a7dcf
To: Sumit Garg <sumit.garg@kernel.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 ~postmarketos/upstreaming@lists.sr.ht, 
 Biswapriyo Nath <nathbappai@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798694982; l=1380;
 i=nathbappai@gmail.com; s=20260718; h=from:subject:message-id;
 bh=9GE6R1FXuuUvr4T+xTMynPDgbF9HR97Jcqz11t8o40o=;
 b=EOcZp6viplbSUcjR2hK88IJ6FyIBc7vrmSVk0lA8VGUbHr3dHN4zarvCYsFhchJxFztYPxpAu
 tCFM8Q77/A9Btvg8H3AqQXyArNBdAQg9AQhvNNZxg8m1Pct9t84PTyG
X-Developer-Key: i=nathbappai@gmail.com; a=ed25519;
 pk=ATtK28d7wNTkFPtwgWLEaJ1T7ikcnGabljPw7CKsQ0Q=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The new values fix USB initialization in SM6115 and SM6125 SoC. The
change is imported from Linux commit[1].

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=2f8316ab844adb8f172984216c72506ccba92ea7

Fixes: 8b133fc19c6e ("phy: qcom: add Qualcomm QUSB2 USB PHY driver")
Signed-off-by: Biswapriyo Nath <nathbappai@gmail.com>
---
 drivers/phy/qcom/phy-qcom-qusb2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/qcom/phy-qcom-qusb2.c b/drivers/phy/qcom/phy-qcom-qusb2.c
index 6278171b100d..3cc761dc4375 100644
--- a/drivers/phy/qcom/phy-qcom-qusb2.c
+++ b/drivers/phy/qcom/phy-qcom-qusb2.c
@@ -154,9 +154,9 @@ enum qusb2phy_reg_layout {
 
 static const struct qusb2_phy_init_tbl sm6115_init_tbl[] = {
 	QUSB2_PHY_INIT_CFG_L(QUSB2PHY_PORT_TUNE1, 0xf8),
-	QUSB2_PHY_INIT_CFG_L(QUSB2PHY_PORT_TUNE2, 0x53),
+	QUSB2_PHY_INIT_CFG_L(QUSB2PHY_PORT_TUNE2, 0xb3),
 	QUSB2_PHY_INIT_CFG_L(QUSB2PHY_PORT_TUNE3, 0x81),
-	QUSB2_PHY_INIT_CFG_L(QUSB2PHY_PORT_TUNE4, 0x17),
+	QUSB2_PHY_INIT_CFG_L(QUSB2PHY_PORT_TUNE4, 0xc0),
 
 	QUSB2_PHY_INIT_CFG(QUSB2PHY_PLL_TUNE, 0x30),
 	QUSB2_PHY_INIT_CFG(QUSB2PHY_PLL_USER_CTL1, 0x79),

---
base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
change-id: 20261231-fix-sm6115-qusb2-9991f59a7dcf

Best regards,
--  
Biswapriyo Nath <nathbappai@gmail.com>

