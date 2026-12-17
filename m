Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B89606A32C
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 20:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JH0u1jYu;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=aeEjmqr3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0D3BD60F6C;
	Thu, 17 Dec 2026 20:07:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cQyhlKVtr_9S; Thu, 17 Dec 2026 20:07:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 571F360F82
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797538072;
	b=ClI/IXwrhWkNtl//OD4nHG0l2gK5R/kDd265PzKsGgAt27b0g4HVOcDGo6OVtHI1Ku+b
	 VzR0Xj+5RfI0xCpNCgC7iQ1yUKr5PuRFMLEdRHA+tPVycxsQV5aXqMAy5197ehRDOWXsk
	 LNOC/eWP4UJbPW4ExqaT0JEtVeBTghtxXiCRvOmeYWvHuWSmGeUNWjcroGB8mTNc17E1s
	 TjzOFNcJhynodvHlVe+11+jp0Tx004ig7VSQ9RUUIIOS2JG08/vclLvoFk2A/PD4UZpm0
	 U2iDdOQIP4C9aVrJwUUCwHnLQJNACDOQQtrkNbZXVQaHXZbbgZWYISaIFEXdW+gsE7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538072;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=IgL85AC7nZoD+owHSIOmh5g0/KHvofbF7N7BhYot4YY=;
	b=QPy+v5JUS84erMOBZL+S7d2DKnSzRtVR9mxeRX/rrcANeq/Mon3FmzE1ZWhhGJjRenN7
	 HUqvfsYiN98VnzersSEDEW/6rVuRREIhYSPHy511J+tQDp543Z0rgfvtL3rO2H1UObtRa
	 0iJYV5hfTSCqeLjiJDMjsQeK509a3CM0t9hdGVYTu04E4RRq5Ci49rLJHu15ibAWComN2
	 vZ000rllgt1aIUNhcCSBoLWhM8XRnFQ4AHhKcnCaAstyI0xYNiq7FXS7vqS6crZUCmp82
	 AdTtIBJw+pwWDM77B6VPDP6ccj1al8/BTbOV7kCb0YlrWUEyt5Twi87R2KelsgAGOcQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=aeEjmqr3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797538072;
	bh=IgL85AC7nZoD+owHSIOmh5g0/KHvofbF7N7BhYot4YY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JH0u1jYu7suogaovPAf9AmJ4/XJPtPy74OeFAIBHEfQwdmcmsOcz36b8GroUsh7As
	 Q+JJmC25P0i6SVCeFeNf08TFuPkS0w6cWWJBkv0aAYLH2cdQ24/yznsAppA0wxoSbC
	 uxVB8HFfwtt7alaUX6SHegHkGypaYcD6apLuWjS+T1aT5ibBEpKcMj1/kqMEm41jud
	 +Eetnk4UYJaR0nIk1s50D+YQ64IjDadlxxkPel+RFUfauZGFe2dC3OUs+NgxYB0PZC
	 q/aBp0P0m06i8JPgfLvWWKWkTQrT2m00EDA7m6lvJvE0v3weoFCAudsBA5nZfZALVh
	 LhYKleo50d2dQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 571F360F82;
	Thu, 17 Dec 2026 20:07:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BF2851BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9EE1F6072A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oQM1Khsl8N8Y for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 20:07:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F9A5606ED
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=aeEjmqr3
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com
 [IPv6:2001:4860:4864:20::30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9F9A5606ED
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 20:07:49 +0000 (UTC)
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-4a76f63b243so1273648fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797538068; x=1798142868;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IgL85AC7nZoD+owHSIOmh5g0/KHvofbF7N7BhYot4YY=;
 b=aeEjmqr35LarQmPpXWWUFfgrRvjguZAGEtQmmlGLoswrsDpulzZIvDoYw8K2GoDueU
 pCGVvhLcykgTrobt9QyGRPMNxuVeLv2xZj0fqU5YMUnLA4+g5CZQo7OEof35pj8TtOgq
 EGDCLeRg31cH3GqKAynNybTW3w/KuEyRg+9rU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538068; x=1798142868;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IgL85AC7nZoD+owHSIOmh5g0/KHvofbF7N7BhYot4YY=;
 b=LPw8Tp1pM9WXahjGfOBY0ywhEetXu5MT7n126dO5yG2Yefi2aFgzD7J39aoEn9vbPx
 PtNnCMmtGvykawOmwdPBIUXYCKmu16dPF9jFnSBsJ3nPSoU5Y5l2skc3HbVqbdNJ2AZu
 jAN98T5KkxE9BS/35rV0iuFn7trTX9ZzLNXMy90PlmfUG3U05zyYc+aBY+BV5XEI2yAi
 uyfg7LxQAH1mjExmJN3BVhzrLu2MYw87XKPOb5tOVjvj2yeBwSLPQ2gp+Q1IhGjmexc2
 Le1Npfmn3NVNUQwSnkNG2Sbtp8zG0MuGNjEmXvj1Ho9KIt10x3GPOuyuZNcI0tEtQq2F
 oWBA==
X-Gm-Message-State: AB4q+uFKGT5egTDY/asaOnVAdKLLclbpsKQr2BvpQ+Q0KMqJI6lXpn5F
 XCOdqPSt18122gU1fl67TaZQ4Bfx2xOeNzgbof+amI7k0aNNlLLlUUsGyej9o15E6b0=
X-Gm-Gg: AZFdTZf92+cbVX7hjPHYCozw6nhBAhfsNiJVz7Pfjn4SoxG+bYXZezxu+rUNrw9GX5R
 hZXZjBXFdhEOMdwVXxDzUjObxwpOri5RrMnmec7gM4h4AW22doTGv5taOEcmVQkDwCY0yAEhB03
 88PZQJf/67nel1H0IvdD72uDvtN8fQYATQi7fgJBoQDqINvhIqPsARkKyCDmMwl7v82UpLorUFs
 ctrayKm7XSPF4EIVukJyCM58efcnYhK07gnzxgOwf/q8IvHPM42i7KvJfi6Wyzxi+ObrBCIQ/IN
 qepyQEtYBdGlqM1gzK15KrHJmVCA0wmokgF0f6IfWtwskKpCb7+b53XgvqIudAVB7svLfhoEn1x
 Et6bzVd84iE/s0oBpxqUImCJsnLmg9HKZcz8oHDlEkmG2GI/se5M8StW33//eyyPNY89hym1qEg
 6+cFzpf3dUzfxIRl/+DCLClmrWB20ouRUK3YAKyDVL34JFd/EogPyRB5rXbQABPXNkC2wtxBZ5Z
 Z+QfFtCAt80I/+ucl7dhZ+A3VU85jaGdysO+HliD0Q6IcyubzmGUZc/ZsC8rG7z/sP+mPZxzCrK
 ekvsX0VUduE44TXqfTIgYHtfNi6/xOyC+ZhX+hUIh6vnCU3xFQ7sURaqVrTr1kdRu4AEb5baCBW
 5vAhA4Ftx9zBM8qlcHt5AvhuSMujEkSTNRC9gsJsGeS7IzD+Wds3QfcNUHJQI7jYIALni+G+KuD
 nVJCYWP455v3Y+8u0os7OIIfp2/F7UXR7wvJZTvEpEWKdAKSpLyX8=
X-Received: by 2002:a05:6870:b018:b0:462:ef7d:2a4c with SMTP id
 586e51a60fabf-50c8b6e0b6emr1781273fac.8.1797538068355; 
 Thu, 17 Dec 2026 12:07:48 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-50af7968018sm4142151fac.17.2026.12.17.12.07.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:48 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Cc: Eugen Hristev <ehristev@kernel.org>
In-Reply-To: <20261113154504.1213229-1-trini@konsulko.com>
References: <20261113154504.1213229-1-trini@konsulko.com>
Subject: Re: [PATCH] arm: Remove gurnard board
Message-Id: <179753806776.1207756.17111502731145122614.b4-ty@konsulko.com>
Date: Thu, 17 Dec 2026 14:07:47 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 13 Nov 2026 09:45:04 -0600, Tom Rini wrote:

> This board no longer has an active maintainer. Furthermore, it seems to
> been untouched, aside from global changes, since introduction 10 years
> ago.
> 
> 

Applied to u-boot/next, thanks!

[1/1] arm: Remove gurnard board
      commit: 27731da713cdd402b49af5f121797c62cc825560
-- 
Tom


