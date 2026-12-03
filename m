Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7735606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ygeh2mk8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5GnUFQY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84C5340D8A;
	Thu,  3 Dec 2026 23:40:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OonH9Y-gUets; Thu,  3 Dec 2026 23:40:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3468740AE7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796341205;
	b=ED5LfFuBWkCJP/hCqYJcMuk7JjMuPBmcTw4mxONP3JgpggvFsU09S0WAh2o+vF4s96Os
	 dHu42f+BPftKMQ3+Tn9PAseMwgoKFIROpsE9lA0tW2qaP+vp160lpvzDOMf5DLtw5kGZj
	 qctQjXfYo16Fiuhj2xtKtxPeEmpfkzxeyraDKhWOKtzx4AN2crJz5nuYc6cd0cTosXgOV
	 QyGHU4B+ZWQ15R10X6SXNb4BynFDyrA5iRViTBiuE1odsofOFVOVJj25I53Acui1eORkA
	 qC1kDdtBRIiWsqGsx6VKHzoHneiTt7swuC6BAkJh/qSPlOpcMcqHhpDNWLS+OklGMtg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796341205;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IduZYXtJVyXq3uANcd9LiptyyUxluCZwToUsMimyp94=;
	b=cu45XUo3XcBhNmKWCY/fqMJrxOgaYH5Sx73vijfR7sfde4PiXXjzA46uEfPtOIhy25Ko
	 Gst/OoHbUW/UxGaWZEozF+U4Eev/0KuZKWCUoP8ZB9SsIjD+ZYbusV/P6zGuIJIFldTB+
	 vcMa2LCvj0IoMXClgIRTWVbY+t5IA+Ev8Riat2YsPLSsMnSo5ywIcnmvIJCRvsEjZWhM2
	 0QwPxdk3NFHo4gldLUCdtalaJsAnfCD5atQCTjLI2mQ7ropHf2J4REXOpQRFNqyWcHY7Z
	 aRaqikVhIrrggu13LVsRDi6N4IMRY4Qr0H7rxnGa0pQg3YKV1YX/20Kb2YqWRdUqo9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796341205;
	bh=IduZYXtJVyXq3uANcd9LiptyyUxluCZwToUsMimyp94=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ygeh2mk8ut+9WFz2ljNWHxiIcQ+9vSiJoKKFe7MszsuIvJZKbpS6wWXpW1DszEli8
	 vHg/Cc04WomWXPRpBfImmaYJerGUCF/SSiWpFAfWdmXvy+BuQAseIMjJcqbnB9rwKk
	 IfcY9C6efVjPrX22e2O/bKVPqifDlJCZeLoMs6nqTlItH/SQ/or3W2Rle5+Am+ZIbN
	 xijtsfqicDVbA5S/arhYZK68JM9xpNO/eW378zEyAKkJe8h2GdaKEsm5NzeF8/S3im
	 6ynXjbr7/qVzPM252DNLuMCdVVmTZSfkJ65bnuilg/ppIIm5rW95tZdiAvHzL4I4dN
	 iL8X0EuZNvbZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3468740AE7;
	Thu,  3 Dec 2026 23:40:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E70F0E0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:40:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D8C49616F9
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:40:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vXDwRD3WnmMV for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:40:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9875F615F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f33; helo=mail-qv1-xf33.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=b5GnUFQY
Received: from mail-qv1-xf33.google.com (mail-qv1-xf33.google.com
 [IPv6:2607:f8b0:4864:20::f33])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9875F615F3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:40:01 +0000 (UTC)
Received: by mail-qv1-xf33.google.com with SMTP id
 6a1803df08f44-92123f02faeso4312546d6.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796341201; x=1796946001;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IduZYXtJVyXq3uANcd9LiptyyUxluCZwToUsMimyp94=;
 b=b5GnUFQYYz6C8LhHTTclKhZ8FWD15zV3BcTImvZ6QhQQ5Hae92SeRJcsvT94wuTcmB
 IL0nnqHFeNCTYCsKKsScGg+9jYfDIaoAviWOK1dnOJk0wy8MNLlotasFM1WLvoiLJL64
 zrcGgwSO+axdsZyLPfNklreTb5dvnd1x9bXG3pskbN/I6sOaD11JLXa1rrd1AtSo9lG9
 w8Cw8tkMEgqH6ittrfo+DKYEV9uOnz0oBDAdllLXrEXJEoIkCHJhMnBBL8PPvotUfFQt
 mx5zSw6I9CVl/vnjpDI6TWzp8UU9ncJD8QI+56zQPmetHyUBX+fufgHNZyP5knFpr2YC
 Ylfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796341201; x=1796946001;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IduZYXtJVyXq3uANcd9LiptyyUxluCZwToUsMimyp94=;
 b=ft58QvkqZ8ehcmLn/ne9ugvO42DOSaHXSVDdsh+RtjG4AZ0MJLlzhG9Dg+vg5M2vA/
 itMR6E+FEQiOZbT/xaY9azoHAJ97svDu199gB5iJrtIqbvT7bQFmXYHT3cZLRZkcJXf6
 3q4QUtAFCTiSbNB4Kly0VRJUvvZnU5bmdLXuxJmajXH0MbWBpc9v0Zc+Vzc0DwJ3oGce
 G0jrYLjuKhpG6WPdlc9SWMM9z8gR2tLit78qtRQJ+BZZk3s1yKNW1t5eH5N4HVG37lfo
 l5vz1dxYvwkOrdTCEEFvfX70jLQ5ci5yaURM9k30EPI1N91zy3HnBFGT47CLeCr746hm
 J7qQ==
X-Gm-Message-State: APuU4Z/FD+JB1KpxyVc01MUlyvDnGe/ZWJahS+vV+IaHVaBivh/W11jc
 XP5BIecrSiFn6OV86AiZnxeQkYtErNVxuc+v3FtFz90wEdTytpwivu6UGhlzfG7B
X-Gm-Gg: AZFdTZds5/Hv49shJUbATxNtIbMehJWnMvdQpSUEMvThJM2ORJyAEgEhhVKxRwVpC39
 vJXGe9PUrnc3TAZ1XYocg3Lz33HneC+4tqx5Nr805cV6Gsql+O7KGSQs5xvThWwyvs+XWS4tn72
 SsflKknvkBFP656e9jCkLQFC/EBg8kNUkKFoiKgA5bxVe4Dj6qxMbAu/CbbsncAT6CY+3AnPcHZ
 mmMUVj6jbQyLkNOmiyr3yEWCikfE5aVIqZ0/6Gmi7GbchVKbpQFz40qBCPeDpGkkTKbTbz3HVlz
 leXKw/Ie9vU2BPX261QQLrXX6x7NwVU7+Bn8VMzeBwCDiX+Fj/jpbsqJVvASa6qlJbfSIf7W1Qc
 wqj1esrQarMDqxNSagUikGVKyr0BocSi7zXbVRSaoH8uZgBQ2UVqtBcFMFlfUDXarli81mFLEym
 y18y3FFLIj5LJ4r6V3IpWSuLAAXTMy3AwMrDuJnblbvlbbOBpEMlsxrLL1tRVGzZjYYCGsAUwFC
 3R30GFr4hkeuXhzIN2f0pI2thEaTA1y2jvmUxLT7NYu/B49Dd8rg68Lnxclv9Jh31V3y6i3NkSR
 DQ/dvjEk4KA4OuX8B7+UWhvkB8oweIsY75eDmPtW5iVRzc3VtfU=
X-Received: by 2002:a05:6214:5983:b0:921:7b03:3fa2 with SMTP id
 6a1803df08f44-921e2693fc4mr4411706d6.55.1796341200745; 
 Thu, 03 Dec 2026 15:40:00 -0800 (PST)
Received: from ubuntu.localdomain ([184.147.215.64])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05a4e1fsm7264176d6.36.2026.12.03.15.39.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:40:00 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>
Subject: [PATCH] MAINTAINERS: Add an entry for Firmware Handoff and bloblist
Date: Thu,  3 Dec 2026 18:39:45 -0500
Message-Id: <20261203233947.1877578-1-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I have been working on the Arm Firmware Handoff implementation and the
tests that exercise it with TF-A and OP-TEE. I would also like to look
after the common bloblist code, command, documentation and tests.

Add a MAINTAINERS entry so patches touching these files reach me.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 MAINTAINERS | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 33af5ed3075..8fe519a3579 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1046,6 +1046,19 @@ F:	net/fastboot_tcp.c
 F:	net/fastboot_udp.c
 F:	test/dm/fastboot.c
 
+FIRMWARE HANDOFF AND BLOBLIST
+M:	Raymond Mao <raymondmaoca@gmail.com>
+S:	Maintained
+F:	arch/arm/lib/xferlist.c
+F:	arch/arm/lib/xferlist.h
+F:	cmd/bloblist.c
+F:	common/bloblist.c
+F:	doc/develop/bloblist.rst
+F:	doc/develop/pytest/test_fw_handoff.rst
+F:	include/bloblist.h
+F:	test/common/bloblist.c
+F:	test/py/tests/test_fw_handoff.py
+
 FPGA
 M:	Michal Simek <michal.simek@amd.com>
 S:	Maintained
-- 
2.25.1

