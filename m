Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF716606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CEf/BApH;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=jCmT5iEp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAF9E40B50;
	Fri, 11 Dec 2026 13:37:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BLaArMWChVML; Fri, 11 Dec 2026 13:37:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EE15840A97
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996270;
	b=e9z3TF2vXcUl8Sh7bqtYJR8EYrco+2PoMsMrKMKN0OOhTeRFhmZ6RFnVum7m06SbMVEA
	 8NR8xqDQaZYrRAx4bDQz1w0kwBkHWXhQuRh5UdXp1irCv3HNB606BtMVe9wu2Dbntf92L
	 jlr9gLCM+Oe714U7VcoEQJ0BhdpWLPW7zPoDWu+ugsZ/TEpdjhRLl4WaBnuAUCiaJi73r
	 kcu0H4ZbjXayXGTQnxtsQoHtOsaafpxqqYlnQPD7a44dTF6dDiOn9+a8c3oetMEq2043P
	 75X0zACUtvyE8u7A9baSOIjrcH52RBSu/8he9OXJH4XUsRV/ehlpXCnLvUlOuFURYqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996270;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=h0zEsJiRWLwKFP3EHFRf8AAFBP+tE5+3JIBSGQ5lBSU=;
	b=lILGQXNwIWu9kQzX62ubB/jIHKbRu16uedCwuQO6qxuXSfgfj+ivMYaL1M3NUUlxMsGx
	 TWWJbml0K5oirkwsFtIsZosn+HzK7g846NofJRYUMrArSx2yTI33k2v5D1LQVAfhr5fpr
	 nyvUkTYrTDaoSBr1DZPWn/O5BxplUbPas8DhkJtYMZQVRBd9lZoxILGbRC8DyD3WvIAGQ
	 oTCQyAH8LSdoMRXhcA5gdiE+XnGE162kmQlRDB3pZnWBXbZZS6anRTqlPyeRYGve2xhKD
	 2HZG6VceUN1DWP8+ok5NbMzZNjuPpn6dKdwUSh2I0dk0oHHdGDzmBqGP8+Y5gYEu4ZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=sartura.hr;
	dkim=pass header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=jCmT5iEp;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996270;
	bh=h0zEsJiRWLwKFP3EHFRf8AAFBP+tE5+3JIBSGQ5lBSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CEf/BApHlf0blcmW0flS47unpA/tSnC/htf/jkZ72xG43gBQ60/pqezVdD6hVhlxG
	 4YA1L2y2uFraET48I7drf8W2I4Oc+68dADoSrDUjO5vSKIi7jbfJmPT/4i/b65jnNk
	 2wxeo1d9sg2AhSaZhaguDDAJshdtWc4pDnQ6If8tzv/l0VPzxPMJG9G9Sh9JLmpfUY
	 ZdB5Rf15W52tVmlOArYtoNu+iDatRCvbP2L0oPoJjqu94qzbsqc4PuW/9AO27j1VbJ
	 acnI72ewyGn9brl+XJFP3NoxdhyuiL4y/F1Hi0RrS36O97GTnuUn+HfB2x99dxCVC3
	 ptbZxFwX/4dKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE15840A97;
	Fri, 11 Dec 2026 13:37:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A9E5536A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 902AD40B3A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x3lROQuMw6PA for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AFCDD40A97
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=jCmT5iEp
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AFCDD40A97
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:45 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so8353035e9.3
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996263; x=1797601063;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h0zEsJiRWLwKFP3EHFRf8AAFBP+tE5+3JIBSGQ5lBSU=;
 b=jCmT5iEp4N2TY6I24DkpnHW0Q7kVDA3hBl8ZzkRzqapuazPQjk7tEVpMmSuE7NJXWa
 zvVkWZZKb24ZmZeWWRlcQ72z9Ig1ew26jeKe7ARmb72S3LRGCpK8yYl6x6CMSQUhU/Sc
 lF1c2E3tOdWM4RZDf1FwApyjhWQhbYcEtQO9z6HnL1QbnNTE/8VMrRQ8b2+jO7Mxsj5K
 +rKozg0mFVyD6h/4lmGzIRsKsUcKVSCX/6Ud2Z6Nq2qjpr/11959cdJwdntD/o3QEkkN
 PoF+MGz6zoNzUlEjznVijj6McrSjT6vZVEJSWUVkWIFYjktXOD8BEj+zRvEctnYcg7aq
 wRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996263; x=1797601063;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h0zEsJiRWLwKFP3EHFRf8AAFBP+tE5+3JIBSGQ5lBSU=;
 b=No3/ovs1s2hWl0psp51F4S+tUF9GJLZa+0b8G4mOD1uSRU46ccunDSMzICn/5cOlfQ
 qZuAPjpNLEIEzgHGHeZkDpcnE0Q/7X7et7EJbT7lw323FvCA1PqxqSoFvTX2U6wcY/U5
 ToJP7Qk9GnT43/sZKQHsAAbOHcTFJTTxp6yQg6xsMhGG67SlvNNV+2ArX2QA+ApVOAkm
 yIkscZ6FdYlETJlA3e9zkdST8ytyVgDQdCzyS9J33pK8P80PODa48CH9m35+8y9AYyU1
 STl5df3BGibf3RHpyrfMIaKjeaQZBW+55agzUUNa0oClaWP7fj+7fRwe4VN1RLoLWZSM
 f8jw==
X-Forwarded-Encrypted: i=1;
 AL+hErHWTJ1tPri77jQDgTF6k3m2m8D1sKG2yY8xnJDrHfLTtNmAHkELcjBdRLFts3pw8AJ49erPBE8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z81apSuYa3Zzack0bOydwTsZTaPgy53FkLoecXnIZQpzpcEfYPu
 CGfcCj4fngqMtVNCUd0OzoF+CfT+lWPu9mlwLTIOieY1/oLxDpix2fBGEMo0ZEk9Dhw=
X-Gm-Gg: AZFdTZfvunwEk2F7aZpiellpFkEyeoGH/nxL2P6H6o3xIyJj4O+H4E2h1cXNbPuGE7j
 Epubx5a3V4fU2K1GtlSV63+rn95mzmBAsoSmm3+yPP9Jbqq/DixOO6VuPliCv3o7+G13pd197Ly
 NqCtdaVw0knzh8a7lbP9/7SFA4zNiv5U1H0inDuUQsm3QROSSrJ/JpqZSM5exPT1GzT2tBAdM/j
 XwFiVpogpW5qcxFLXVuHML038iOBjgThxvsJmnlrD7m49NZswPSnk+MNnecs1GaOc0OUhOLH702
 HoovjWddtCQnoH7thdUXNsXahzwE91jUPsNRq/vP77CMxZB9Zx/5YyWtptjKErPKK+23dDdJGrE
 NRlio4RxulVkXBpW8d5zulyV8bslKoRCIxUXSiedNaEkByhbJk0lwE1NSAPX8LLmFd16QPN1v4+
 3D0aD776BeyrzBN+tTRVE49ySaf6GdLP/OBgMyDQU8OCuPA7rjeReIUIND83b14R+3pCjgVdNkT
 mw0sbKMUgkNkmADZrLvnwbbkZBPpVIdSTYSY2nR+FkaJ2xnV8k8vpMjMn9eVT1qxHv6rr1edoM1
 hKRLdA6tTrukkTO1/i7rpQQnPlpVu8eCXakTZsWjibnUnFNqy0DCVtmulmQybX7N/FWYTf7w6dE
 xfvKM++D3nP1EgMGDfpFMTkwt8XuLurjshu51wi97KUIozhTFrwzYjhzAU5RyoXQ+9wT0Lly06Q
 3YGtnwl5K+9YldAbQEWzkMTiB8KhjhMITzdPL+anFCiE/X
X-Received: by 2002:a05:600c:e558:20b0:4bc:22df:9099 with SMTP id
 5b1f17b1804b1-4bc279a1314mr31631055e9.3.1796996263491; 
 Fri, 11 Dec 2026 05:37:43 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:42 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 02/15] serial: atmel-usart: allow selecting from
 ARCH_MICROCHIPSW
Date: Fri, 11 Dec 2026 14:36:20 +0100
Message-ID: <20261211133730.975206-3-robert.marko@sartura.hr>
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

USART driver is reused by a lot of Microchip platforms, in this case we
need it for LAN969x so allow selecting it when ARCH_MICROCHIPSW is used.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged. ARCH_MICROCHIPSW is now defined earlier.

 drivers/serial/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/serial/Kconfig b/drivers/serial/Kconfig
index 9ebc251d891..8949aae0dc8 100644
--- a/drivers/serial/Kconfig
+++ b/drivers/serial/Kconfig
@@ -693,7 +693,7 @@ config ARM_DCC
 
 config ATMEL_USART
 	bool "Atmel USART support"
-	depends on ARCH_AT91
+	depends on ARCH_AT91 || ARCH_MICROCHIPSW
 	help
 	  Select this to enable USART support for Atmel SoCs. It can be
 	  configured in the device tree, and input clock frequency can
-- 
2.56.1

