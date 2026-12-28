Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C36606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 11:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ABj1pu2C;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TcHaSXze
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D616C80BB3;
	Mon, 28 Dec 2026 11:28:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yPWim1In33nH; Mon, 28 Dec 2026 11:28:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1A8D880ABD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798457318;
	b=WyrSbeqeb7DNPNIeJ9VtPlDWGU0fc6MliHjodXE4T8+/hirrMhVQkZ9I61c+4rgfK2vp
	 0hQ89itiuLKZQ/rViDRNuQNa21F4vG1jyQiIy+Jy9zUQjKPjjHf0aUwk7tqv71fdTV6eU
	 VZ/QcLMX0/a8r8t+e7cWRbInH/DJhw3AgK1cZLNILoyS1Rtf2QjbUG3QFb+i/tPkghfFh
	 0munmiLEA0ceMFiMJoLhF3dfsP45+o10EPFPUk08PYpsbu6NQGyF+0A5BRwQ4rXPk0gcs
	 LDqAXxhFbox91unEBRaWC2E2E3xVC+88OXPokwgrRNBEqjqPa/BY58Q4L0+Az7WwmVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457318;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=x7r+qbvjS12srvMfFQSHvOux26GxSdzvYNRR/WI3A5o=;
	b=IpYFflJLGKAI82OxrLadgIm4CcPg6XoOQSND0O7zRIfB1atJHAUvww+9KUCm0n/6v3WE
	 8HtEidhrWJuikS7f2EZkcttwj4e2inlfVNiEgxZ9rRGByk4ukBcmufyV1yFQJrW8q9I38
	 gQzGe19Vg+sU/TGcdh9ECgOkVAkT0Wz58REAJF4ElzOJ3Mg8HzOLB9yFwXTNPyQ9Xm+ay
	 9/DfF/eANNQtLDDCt8g+gPU5AwQHWZnBPrNB8+7LE6CoNDsYUGGoeakrYzKQBO4seUMDa
	 uITAaKkUIqQHeWRC6s+gXEWCNE5s0fkLHa1IDM3zFcrhTi0099lwQyc/cb+1gvjasoQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798457318;
	bh=x7r+qbvjS12srvMfFQSHvOux26GxSdzvYNRR/WI3A5o=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ABj1pu2CR98FD80W+bz7f37pIECDkNGPLXME8nTlfnznGkVh+356axzDqGAfHSzmK
	 7ylHKJY9UTF6YLrYWtjWPuKBn54yX0R5NaSSgXOFHhFrh0/kdrwQ/MBxFqzQfbOnHU
	 TeYtUFGVBgq2JNuR6Lpd5WwHQQSaezDsJuYw1UK+mjqoc0N58DuT1E+3XnRWif4RAx
	 X2ozyBpgSYgajVCb1JH0F3IeGEYR0BQfBAzk3aGKuHQV/58Ma17svJpP5BHI2LATLF
	 rCQQOQrMwhOmOQqG34rwypZUn6vS7Es6hG0fQ8LCews8SYVGxHtvo2q4/IkmXgbdb+
	 QPkXSA/hCnrow==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A8D880ABD;
	Mon, 28 Dec 2026 11:28:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AAF296F
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1B32E400A9
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YfldoTXA7gfo for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 11:28:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 54B694008D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::430; helo=mail-pf1-x430.google.com;
 envelope-from=jjc@jclark.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=jclark-com.20260707.gappssmtp.com
 header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=TcHaSXze
Received: from mail-pf1-x430.google.com (mail-pf1-x430.google.com
 [IPv6:2607:f8b0:4864:20::430])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 54B694008D
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 11:28:33 +0000 (UTC)
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8f23caebb97so3405544b3a.3
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 03:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798457313; x=1799062113;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=x7r+qbvjS12srvMfFQSHvOux26GxSdzvYNRR/WI3A5o=;
 b=TcHaSXzeLDf4A+PI1Dfw71JRcB5EALqqLht2Neew/DXbrM0HhpuCvQddE0x06JOVhE
 i+PbEkm2cznTiSg0gjFDSSu6u+uAWrURHMcEXykm9+WiJzOividQ1Lng8Imz8McbfkQ2
 pqmRRMEVjVDxgM6JuhTzJaVjfOsvRszdoMLCQl3SS2SQX0NxAXywvBzC3I7VZq7Rbv7j
 twEHfEm2eTCDbkKzThYnnhUmwcYR1te7gdwK53c/SZZjBzJVNFG7KgtOp0N5QzD6Ii0u
 LI4kUg4IrthV6wqvEaedmrRQAkMoUeGjyJc3orQcSSEi2crv1NeUDiIexDKXabj5XqAC
 B8lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798457313; x=1799062113;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x7r+qbvjS12srvMfFQSHvOux26GxSdzvYNRR/WI3A5o=;
 b=vAWBR/61UDhAQrJpj+KVstCAK4OJPHp0+l9T9Hqa3T2uh/HSwUrm4vRFWl/iFcC6O4
 QV/ftPoBHx2uoW0JqV4Y/28UGjwejJG0470NHPn2uh5abh5YfeIVDIcxSH4A3z7lBZWF
 jQ9dadsU28jn8BjmrraReiehJrdEvttuiJcugaPdQlmcN9MkmIdfyy8GIQEaQZIuw8/R
 AK4TubCrIKYypOiG+ijs3xG2z92y1Zh7roq3PIswBmpawGukNCOQs51tTvzvP3MatAFy
 0LK+ujQ6DesVpuy8VFkK9J3GmhcFtP0/nI3taMhnscn23CriC1V843grFOfPA3pyuNTo
 I1kA==
X-Forwarded-Encrypted: i=1;
 AL+hErGF2nw1BAF5Kc1t8GH1W6ks3P/aInxuM2xGJazt0oLqvXEs40WP+NC8ovy0hnv5R/tBSl+aZYk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uE1xPAbU2xPgbK3+7VA44tzEEiCJNPA5JCaJ6FAHWysZsO/gQv4
 TscH57LaOJZ8mHKO44VjQXyOwBV/RsBuaqvGXeUWitx2qk5MbiaqekqxPSde7VC8Fg==
X-Gm-Gg: AZFdTZeJJHqcQxUMUq2YSolkBUVAa5oY7SnzXm9auoWSsvSBVgtuNwIqsnT63VKQBl/
 OQ9YfLS18/BlRgOqpwdc/QcaJWfdUdXZ7GYvMUzEpjwMvE6ket7toZrdfWh0sQbMugAI7FMr3ef
 FVQ7JM6n78vhnQDBNISeKnzZxglBjs3VpFCVHMzg627znhomO03h6m6etDgseW1FthNbM1JOINl
 gtcaeY+RJrckZ0oS4Q0kO2/xtQdCsknUM2xW3wBqcyh/S4SV0o1kXGCJ/cc+UJ+lD93S2J5fkhh
 anjvs3Dre9AcfEoHZEHP1Q9H8GJt3KyiyQ9ItyER6ucGz67KxygAQf3EjkhnHWOL2VOHzJbhxZa
 tIHmsOmYEzTlBacD9Jf+2DCKeedAFLYTd7jBAOOl6DjkflK1QxQwDPXbXmIJz7UY3tW2p7kLKhD
 kJRwpPbiJuh0RHcdnMdZp1Kb4T/Fuk1m0aWoUNneVbxexb6DFN5egTygX0tfd9/l8R8eWlGuJ6C
 Gj+UY0Ijvz5gbHlXuM4Mqt1v9LWTHH1HkuiZ08+xc9Wp74eZXha/cuGs2OWJHr/LNTFQhOxylP3
 d25v6WAGTC2Je5FfaWcAolN0UmXnuBmIoHt2aSco0W2T8XgpgwKGk38mOnY3zu+9HNrI9it2ueL
 FCLGZsetLI6rAWDF6u5/k38KlVIzVUi7gFadRz0g=
X-Received: by 2002:a05:6a00:1823:b0:8e0:f7a5:887a with SMTP id
 d2e1a72fcca58-8f274e264bamr15046498b3a.34.1798457313161; 
 Mon, 28 Dec 2026 03:28:33 -0800 (PST)
Received: from cantal.lan ([58.136.73.247]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623c3casm19992331b3a.16.2026.12.28.03.28.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 03:28:32 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Tom Rini <trini@konsulko.com>
Cc: Michal Simek <michal.simek@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Marek Vasut <marek.vasut+socfpga@mailbox.org>,
 Simon Goldschmidt <simon.k.r.goldschmidt@gmail.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Bitao Dai <btdai@terasic.com.cn>, u-boot@lists.u-boot-project.org
Subject: [PATCH] spi: cadence_qspi: Do not probe on SoC64 when the SDM owns
 QSPI
Date: Mon, 28 Dec 2026 18:28:28 +0700
Message-ID: <20261228112828.863246-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a Terasic DE25-Nano with its factory flash image, U-Boot crashes
when it probes the QSPI controller. The factory image leaves the flash
under the control of the Secure Device Manager (SDM), and any access to
the controller from the HPS aborts.

SPL asks the SDM for control of the flash, and records the QSPI clock
rate only if the SDM agrees. Return -ENODEV from cadence_spi_probe() on
SoC64 when no rate is recorded.

Disabling the controller in the device tree would also avoid the crash,
but would stop QSPI working on designs where the SDM gives the HPS
control.

Tested on a DE25-Nano with the factory flash image, and with one that
gives the HPS control of the flash.

Fixes: 25cc8807d93c ("arm: dts: socfpga: Add Terasic DE-25 Nano Board Support")
Signed-off-by: James Clark <jjc@jclark.com>
---
 drivers/spi/cadence_qspi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
index bb8e7004a34..a47aab006b4 100644
--- a/drivers/spi/cadence_qspi.c
+++ b/drivers/spi/cadence_qspi.c
@@ -243,6 +243,14 @@ static int cadence_spi_probe(struct udevice *bus)
 	if (ret)
 		return ret;
 
+	/*
+	 * SPL records a clock rate only if the Secure Device Manager handed the
+	 * controller to the HPS. Otherwise any register access would abort.
+	 */
+	if (IS_ENABLED(CONFIG_ARCH_SOCFPGA_SOC64) &&
+	    !cm_get_qspi_controller_clk_hz())
+		return -ENODEV;
+
 	if (priv->ref_clk_hz == 0) {
 		ret = clk_get_by_index(bus, 0, &clk);
 		if (ret) {

base-commit: 76e22b74997a8346a8b63cb51d92fb73041d01a3
-- 
2.56.1

