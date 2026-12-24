Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206AB606A31F
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rz0nG01I;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=nX2aVZFf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1DBC60B65;
	Thu, 24 Dec 2026 12:10:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JzcVLcxi5l8G; Thu, 24 Dec 2026 12:10:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 744F360BFB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798114218;
	b=lMUqpgD7TMwnjbc4kpLaoCU2T0EQnHbjK00fVJxuWgUBnJ7OLs6yaXRa6lNp8BNGTlj4
	 UV1xMP4N+noVOyufDlJHSPfhL2M9C0Mge/bIzAW4v+INGKvHbilWmuR8K+2D2VRCW0L6p
	 zFLVmMHKhC3aHblYPk5F6TXK5ZUqfOKoYSb8ylzCDTmX5Z6C9TgQVW9cRqI/BO+E4/skv
	 051uMeKlTsg9k0ytWRxfMNGl9BLfm9a1eGxaDKC5fCjj66NR0tf0PJESRgn+BddqAgM6+
	 FFhXgcWVQzR9fplf4lptjy3OCrsFbu46o5T08fVDa9CuaIFf/jAyfEodpN5FdeIkCBw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114218;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2/Yf2TH85TbrvXnIka5XzwuQpldd2TNnXogzxkHU19k=;
	b=ZMQXY/r/6UMykxCy63d7FxukzInjjYChcKQ+G1W3dE1lXUKjY53yi6WFOLj1EMDkVXhj
	 c+3p/JIv4GTKy/5yY0fId14BVj6bEbqtDMibYNJbLfkHw7OHCifbzdEIjS+xZTOYGu4DZ
	 PYCPwcX5gMJiLWohz3wHhmstbGlr6Iph07KoQNz97yI2ZclFvzT2i98Hkt9DCqDnRlwCO
	 kF2B+arZ0lrA92C7n0TczlSeLV3YHO4VWFrzhuhcwmbl/7QiwZvubOiqzStOpFmgd1BL5
	 uJnsolCa7doT5f3xyH8bacDmkqCjskf3X8cc+WdX7+c2h+7r5EPO22QXh/DErhADukg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798114218;
	bh=2/Yf2TH85TbrvXnIka5XzwuQpldd2TNnXogzxkHU19k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rz0nG01Idm/kfjHyXc+R6ZXCbuMCrkz0WjJiZfBhFM2zUAysiW9GTZycxL37NQGUL
	 oemw3p7JdlqVNGlrI2j0hGqKd5qNpudW8Q2hPmG2K6xLVFJLjwYqoZmC1m6UIJVkj/
	 66hQHKsqO4FZTidsINl+7117MW6lEQZRmsPSwyEJHHuaHBJ5DIerDGhHBJRyMMi+o3
	 1efHPEJtDU1iTAOPK7RNyhW/fJ9Iof/u5EuuuFm/cOCI66zWOn4PUrfbv2h9SF9H50
	 T2UBcaL+HRJHBm3zDgcf+KhXbpdvvDxiFWCvLAV4O0ENoF0BXQLIrL8oGGq99f4mEF
	 J1qIbRyjU+zqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 744F360BFB;
	Thu, 24 Dec 2026 12:10:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 403C3BEC
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3008F40D47
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jBejxmA1zwwK for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 12:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A31D140D61
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256
 header.s=sartura header.b=nX2aVZFf
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A31D140D61
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 12:10:13 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so26543565e9.2
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 04:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1798114212; x=1798719012;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2/Yf2TH85TbrvXnIka5XzwuQpldd2TNnXogzxkHU19k=;
 b=nX2aVZFfNqpyB1042E9lJ9YrmPdu4hBn7KkuK9f+c6Y/uX8KTmrIkSG0EKekhgzPDf
 FF7uaaXswlqQYqjACcMoOhDS9xl/asbMsUj6W7ePKApTXBIA7l5sqMSWQHmlJps7+X3/
 8ZX737l6OHJsfAPq1lHdPsHkqmcEEESvcuJSVU7s3Fq64zHOBf4QTX3Bqhmplo6S2nLR
 t0YXTQXCwwZzQTTHYqTAkwPTFiGCj5Ll2d5HkPZ9CLxahLpYmDkN4XYXPJlQ8k7081fJ
 8MF9s2yxLfT6naKMtBu7qypJCTcWckYmDw6Ia4w9OUM/9AFCRiuGfTXOrN5jT00UAl36
 ayWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114212; x=1798719012;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2/Yf2TH85TbrvXnIka5XzwuQpldd2TNnXogzxkHU19k=;
 b=0Khuw16WLH7xpdkJ35Av3cqsLXJAA0mdIhX8V9QiLWCYyThL6rOlYDUJ+cKuwwWtJ7
 bWl199llfugA/xeBYkN32q2yYq9PEHvzNGpjE21mYt0mxtJmH0IQDqsat1EXVe87cqmo
 +dGWFFgoEGSxil6N82MmEdRMNn0egjoc5L7NugaD0bbUiiXrl8yYSN1ra26+HZFeQC67
 hIX04BfplU03NqIey7wbbUj9caZohIAo31t4+xr2Ifdd2Fg3Wfk/l6/IXj6aijtnD/ye
 IOg0L8QhGq/TUIjdvXeVKbCYHzUJdC/nJr9PHKFQZ/YsghzgxpwwDYoERPs9Hd0F6ZY1
 Q/zA==
X-Forwarded-Encrypted: i=1;
 AL+hErGLr0PqFNQtMMLcA/pPnNmqzldLMJzaui7LXdBZxkvxrZZU+SWYdszlmOnEKBCljy3ZVdirGjQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFE9VLPZjiUyGABV1s9H+zdlrF/ajFFWIgUSW/XUrPpj5qnhgAG
 XIRTeUbS55iKFk0NjiAnRKGAppC+c5aZHS7oDWqhhF2ROtD5TK4OKthvcvopDZNmC/OOK5MR+DY
 9dLCLW2o=
X-Gm-Gg: AZFdTZcvdlocNTllv3aTxsbrFUtE468j9Fz6HneKBooU9qYnMbi7HvmGg/ZO+SZaij1
 4eCgfAV+S+QZgGCU5RumnCTUwih8QkUJg/OHWKgQwDzdfsXBQtCbXiSu4hPSuEe59gJ9Cgpbdyt
 olrXuXSMs0LG8lD27owQMxguUAkVUiyAMGwVPlEI6jOcP5pqbq2VXVi3MltbK4OoENwJBenoqJv
 7oPDZU/9wXaQembniXGVHcQXos0cy7nzDS5sIxbpRn5lxU/jtLRc/To+uPzz7hz3TwtT/eTqulQ
 RkGyMep01HB2E0RyQANsD4+9tkqThPUV1il718g+vXaLyTotIm6w+XM4lhJpzCRQyEK+5YmqDQH
 +HuFoTtxBpXucCscABQdT4zPTtFNsBc8AI6/XdakeoLMkdDw9N6oOt1qAF+HZS7BQayIy6Y5rsP
 5L+gnsnPz6daSSyLsHdiD/wvbP+gdwn8f9cjZOfJrSTlCqsrjlXxHXz9XTyBcAo+LiHs2LhtiYE
 Xi6smzQvUvlTJGzBRzH/zsH/iHB2YygaS2MKrhTawoMcRFTuS9XUquZ+jaTLSVGHPpnmrLPsBYb
 pNWqvSAEOsrkrY2CB2mH/gJmcjIeE7VczeO8h90+YVQGFu7og9+WoQZJ/yqnpcj+0NYJl9PJONI
 XIZS9u+nrobRZZGTKZ0W3tvcAG2rkYoRmMpEamEnn4VVy4H6/OvRQl9uuacuwyXQL8apmODgda3
 IPx43qYFrdx0DKLlHyUtxvZ+Xldrsd3E2dXIinp2BLotFymT0hEfGl3lAx9/3suKnnBEDu8pKF/
 imO2yxnKw==
X-Received: by 2002:a05:600c:870e:b0:4bd:8248:bb01 with SMTP id
 5b1f17b1804b1-4bdcf8ce606mr139598255e9.20.1798114211717; 
 Thu, 24 Dec 2026 04:10:11 -0800 (PST)
Received: from threadripper-fedora-workstation
 (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm15058818f8f.55.2026.12.24.04.10.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 04:10:11 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, ilias.apalodimas@linaro.org, lukma@nabladev.com,
 hs@nabladev.com, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, ehristev@kernel.org,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org,
 claudiu.beznea@tuxon.dev
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v3 01/13] ARM: define ARCH_MICROCHIPSW
Date: Thu, 24 Dec 2026 13:08:24 +0100
Message-ID: <20261224121002.254921-2-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224121002.254921-1-robert.marko@sartura.hr>
References: <20261224121002.254921-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Define the Microchip switch SoC architecture before the driver patches
that reference it.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v3:
- Capitalize ARM in the subject and remove the temporary Kconfig
  `depends on n`.
- Expand the Kconfig help text.

Changes in v2:
- New patch. Define ARCH_MICROCHIPSW before its driver dependencies
  and keep it unavailable until the LAN969x target is added.

 arch/arm/Kconfig | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/Kconfig b/arch/arm/Kconfig
index 93a0c663043..1c3d67fccad 100644
--- a/arch/arm/Kconfig
+++ b/arch/arm/Kconfig
@@ -883,6 +883,15 @@ config ARCH_MEDIATEK
 	  Support for the MediaTek SoCs family developed by MediaTek Inc.
 	  Please refer to doc/README.mediatek for more information.
 
+config ARCH_MICROCHIPSW
+	bool "Microchip switch SoCs"
+	select DM
+	select OF_CONTROL
+	imply CMD_DM
+	help
+	  Enable support for Microchip Ethernet switch SoCs, including
+	  the LAN969x family.
+
 config ARCH_MMP
 	bool "Marvell MMP"
 	select ARM64
-- 
2.56.1

