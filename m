Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAF0606A33C
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HXeh3ita;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=FDMpzt3H
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5D2640BF1;
	Fri, 11 Dec 2026 13:38:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mwwid6T19_7H; Fri, 11 Dec 2026 13:38:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EACA540BF5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996291;
	b=TKKNA6Ba+saiTWNcq3HtpeypjHg2g6gapd2g1EB3WKPGGWfoUrazKHsDSuMtYxqGsECD
	 ebivcK8IRxGZ4m0WAFT+osERneaaKbjJ4zjFSg7Ip83lFdHBOceEuNSYSwhwMouSVt9l5
	 GoaVw3Sl9TCZUV1j0B03u/TRW8qV96mT7o74UT3YtXkKqn/Tn0toBSlIqSOpNM3+vq4uL
	 Knih5M1HEdBR1mL42xlUhUTT5yT4CEOeyoY3J3ZmiB6OBmGCZibelq1FuLz2NY6FpVXZ8
	 NX6aXq0LLQapLzt8OaIsarUOaAFrX84aUgq4SJnWXwfYwKWBCSbWM1r2ope5gl/i8fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=X8TDlOqCYE6Twnyf5agDvGEI4/fY+ygLnRaggW462QE=;
	b=RVAfGZjKFkueFPfRnwqSJwayuXy/kB9RmbxkVFd1k2gFaGp61N6hk/8YVSI1HTCKQ6ZN
	 Wg/ei952tAVVogOC7EPodSZXb95Ihk5eG1SmchA4uBR0R8nzTVgru+CH0p2lHY5WUwcl0
	 hwVAxVLkGkNABvGyoj+Kcer73rNMKfYh+XpxXkOQCEAXlsVbObpSaJArjmfbXxNXSzhTX
	 O7VC7IERPwCncfifJ9S6zBe8nyfluW3IvZUmlBaaQUsAzoDOTs4CeScpe4Lavmgh1RepB
	 fCy3noEiVB92oiR2T2EQgMkdnVf4/+uGJnKZBXpCvBp/G0LeMB2kw/yeVU3bFuJ3LyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996291;
	bh=X8TDlOqCYE6Twnyf5agDvGEI4/fY+ygLnRaggW462QE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HXeh3itaUIU0+fNdlekd6wsU47KDCInVNIrq0swH3Dmy24Okc9PLAUvcDrbPg6sin
	 CLQuR5Uj5666CQ2RA0Vwpjn6khAiQ/QuBrXnvQpwFkYav3Q6n5mvMbWb6y+8TpWF7n
	 a65YotniRevN0n0cyRpBcWOEhuL2mV0Obb8ObHyXib3q3HxUKXR1YBI5/x+kQ3IIzI
	 ifN/j3JbJzlfZLYB/qmIZfeZ06F7LI+rhs8BdL9Bf8RJaFgCHwcbdlIsqq/mevtD1V
	 DlcqmeSzp2fyCyo+s0svZ1tbkEjBX0YteFZEjFZKeUd+tris+vlOVZw/IpQqs33CZP
	 gO+wzOSiP3faw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EACA540BF5;
	Fri, 11 Dec 2026 13:38:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C4ACAF2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6E9C980E51
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id joSE9ciLCWtd for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 932E080AC6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=FDMpzt3H
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 932E080AC6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:55 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc1ec9e134so5649205e9.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996274; x=1797601074;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X8TDlOqCYE6Twnyf5agDvGEI4/fY+ygLnRaggW462QE=;
 b=FDMpzt3HqSqAgszSRLqXhTHL7SaWApnWcFx5sC9Vs/HKTNKYaA79I2YKM0qWcmR96/
 KGBBdT92D9tDw++ug4s5T5M+4rtwvq/XscH+OUAaD+OhpKwb+052bT85e/vp/Oj+ZG/S
 zgL8ErtqcF5xCQWm9hgyc2egvSiVlx8wLIGQ3AG00uEJ7uYgojw7ovhO0G1jhwA3QpTN
 o4NG0zoHiO7lF+jz91U/5n9SiLGL6KUHOFneHwzAg3ZyjYaMR5Xl/0dtJoLOnI9biQq7
 hZ54iWv1n0OhUQqYTP2Cj7AHtS8gcrJvde5TARDWtDIHsROTf5hvAqJMILBKgTSEhZsu
 iWzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996274; x=1797601074;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X8TDlOqCYE6Twnyf5agDvGEI4/fY+ygLnRaggW462QE=;
 b=f2424LZMY4rfGKVLCLQ1ZfQPgGN8aGhbMFI6sIUjJhjOLFzGsYuUoVm594PJqLYoZ7
 w4wFIvixO6HAk7TjycuZOGnTVKr6LfFlzK8dHTThhG74DpXyX0wNo0pKw4Wc5eL48DPk
 DqM307kciQOwfKtmX9IQnAi8c43Xsxn7rDjxaZ+wQZW7sSMC50gsEzPWgYLgVVzTZZqp
 d6Rr2XjuEJrwDt7faICAZmGAuugTFxtyipFbTROiCSeYQIfDNqLpkabM7oKJhpyl5U68
 Y6u0ufO7Xy2oLGviswrBCIUKPCwY5RSdx1hjrcjZB4m5lhWJcd7juKg7bvBgufkHEcP4
 rt0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFWedtWL2ySSrpYnLq29urVw+V1mT5o/0+1fLK6BINzUH4cjM4Bs5r5uSQYjD/S2ncMQMh/CWc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/dYHJ9E0jjtyiVPO5fxTQJ+i8hhFhqInXBmcKP4sN55fRGNm9e
 EediY9O55WsDpT+D23K4hPXuw3iRBzVxhtaABHUGk1fBaet1r2Wfe+YRmIu8YSKaekVqARj31b+
 AzvK2c5E=
X-Gm-Gg: AZFdTZfxyQXiL7dcaaleyEjMy5XzIF4Cfy7nNAosVWVSGPyklTINYlL+UMfUbZSwwQ3
 oMPwaRuG+KWNisUzKgnoFlVNB92GcZMO+usYnJNvratUmJGzuM5A4woSfkPzBhYRsH9LGIqf/fQ
 R7ApnhMNBzzaNM4Wu7plMfYuVghTTuF3Ye4f2i44jH1mOYU0pkZc5sYY9DjD+b6olnivn9zTi0F
 qIiVR6m8P3O76atIa8w6huRu1TrePW3VjPGm9arLhZgNs4oHVOhtG3jkehqY6Gp8vSfyfkmOZNF
 oblarDd4wuO7HxvvPAwrjuayiil+qfbIHQQzcB8jnsa7LFdNbx/HPsUrpglMolLuAQg6P0YC4HW
 +p/xQiyno+2CFLlyNEhKan7KT8mB2gmVahCQ1KJOFXyKz1aYi2HDsQsCLa69AsTg7eDoZAYzvKc
 1jUPI0R/ZlVU4uO9KqKhZxwSOoiqDYPFS806e0//UP4aF6yWyV5U7VlNHpQ6VnBGYI5y3cbw2Z7
 aeHaJx8F61SlEHQ+IF8/uzaYMaChbWsCG7uiZzzWzGgkWlypQ9fZBLl2/64tiygYtkDkd3SBUUo
 vY9pbZlysggvqh+AsPhei8HvjpRbPlxgwUIuOdR6BdJIHdX5wb6dw65zJsQkpVXXQBf0Mu42oxU
 pYWmQ68OLx4Nmfu3AwMnbBBh1cxKKoOoKa90bSbaxMGoP/sKHUAHrdEE6YC+D7g97yZIwTQHmPV
 IHkyH77Q+j0WBxEkJj/LDpbUo=
X-Received: by 2002:a05:600c:870e:b0:4bb:e7b4:31e8 with SMTP id
 5b1f17b1804b1-4bc277eef4amr56131765e9.0.1796996273776; 
 Fri, 11 Dec 2026 05:37:53 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:53 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 11/15] usb: dwc3-generic: add support for Microchip LAN969x
Date: Fri, 11 Dec 2026 14:36:29 +0100
Message-ID: <20261211133730.975206-12-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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

Add Microchip LAN969x support, by using rk_ops as LAN969x uses single
node to describe glue and ctrl.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged.

 drivers/usb/dwc3/dwc3-generic.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/dwc3/dwc3-generic.c b/drivers/usb/dwc3/dwc3-generic.c
index 2406f844617..29f6f136da9 100644
--- a/drivers/usb/dwc3/dwc3-generic.c
+++ b/drivers/usb/dwc3/dwc3-generic.c
@@ -762,6 +762,7 @@ static const struct udevice_id dwc3_glue_ids[] = {
 	{ .compatible = "intel,tangier-dwc3" },
 	{ .compatible = "samsung,exynos7870-dwusb3" },
 	{ .compatible = "samsung,exynos850-dwusb3" },
+	{ .compatible = "microchip,lan9691-dwc3", .data = (ulong)&rk_ops },
 	{ }
 };
 
-- 
2.56.1

