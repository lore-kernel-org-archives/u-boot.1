Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF75606A33F
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 16:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=h8CtvBoJ;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=FHyDXCCB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 005FD605D3;
	Thu, 10 Dec 2026 16:44:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a0uGmOdsbF9g; Thu, 10 Dec 2026 16:44:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20BFF605E6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796921094;
	b=YdPKTOAjQ1PAMhgZhpvOzhNrZFETNKEOrIargemnQibZiYsho3VHkOrTg5WmBJdYNwk+
	 fqVoL44EJpDNsDoxrqF4qdSOs6pqRgzhcJdHd7g4DN+bADE9gqqs64pAtPBo7vDlrrhH7
	 NT15sM2JcmloHWlMGamzLwOiBXpae2ZKnvcyni6+b7+NFJpdSq5HA3ocJWpAjH9RMrG6p
	 K6s0FdyNRMaePTE6VR1ll1mey5CqnzdF2Y/WizmwZUxM6gyPiLiv8bZRMnrr+ByynzsPk
	 Ma9yFLrarEiwzqYR9uthtYzubxCezcYGVr98F7OLrbuwRFiH0pNcHtrN4YHCiooN4mg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796921094;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:In-Reply-To:References:Subject:Message-Id:
	 Date:MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UTRdNOXjuSm9kHiTvurv+JIgWpir9bOqyGKYnnwqGig=;
	b=gq32ogb51pUi/9ukBFfznI3cLDiAxYExbnHDpYWDfpy0rjnETGrK6ngpujrVowacZXMj
	 94Zy//w/PQRStUQhSaERpn6gj/C1Pgxf6evrxjxm4bH5ckmknjHU1zVeH/Eh2jkkvHwNV
	 nkpB9rpaOKrrm42kCKCCd1v3MPJ1b7OER+fFqQYfOkG+FNidGQBFnEh5POx5xPSRpxDZy
	 FvcKDSTcMVHRgUFzlED6ZhlQxOAPNXH7mPWRdMNHhWPTlpD2UWYw6utV0rh6KoLngxOzO
	 JnZkZmkKinaU1ijr1I5Sq0R/TWXcwIersk8fJeJwdG8DlQsxDH+vCSahi2o0yC0ZH7A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=FHyDXCCB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796921094;
	bh=UTRdNOXjuSm9kHiTvurv+JIgWpir9bOqyGKYnnwqGig=;
	h=From:To:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h8CtvBoJj5sxB8+34UUCmhDYs3LD1x4XSxVJM1BGwDdYFRsg+22w9kXtdumAG8L79
	 QA/OxSGmePTDPHjO+mprBMYV5c+I1rKR6oVDAuUWbrExKU7H2WKLZ11mNQJmbZ419M
	 obPn1x1EDIHBGS8Q78lpFFu6cR1WGfq6lu85v4tDsZ+fTuPwxfsMi/2hQ8+uZvRv2G
	 brEYgw4eELX1x/ogBNvWlpeULJ5YLitLw3o4gjD4G679n1OixEe7avqxpMKHguW6wJ
	 xAB9VwYNrmfdFftw+NINvODv3aOBj3Uj5fiJycEhQkCXSHHeY9uE2w7BND8wsBx134
	 499unKx4H33rg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20BFF605E6;
	Thu, 10 Dec 2026 16:44:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 02D37372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:44:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F3DDB60B18
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:44:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZAjJH-kbeNb6 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 16:44:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1E85C60B0E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=FHyDXCCB
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1E85C60B0E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 16:44:51 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-4f5baa543baso1247970fac.0
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:44:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796921091; x=1797525891;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UTRdNOXjuSm9kHiTvurv+JIgWpir9bOqyGKYnnwqGig=;
 b=FHyDXCCBIHUrxSlE8naZDJCBjhuVuSFCYrInQ0aCQ72sd9G3uZd7fRNKLZ3rfG9/b4
 OdnXk7S67/BVuc+gLYNY+Ns5dou2r3Mq14uEFT5mU1GM9Yf1eKQHf+TfOywCb2qE9Yu/
 9VYVIzG4YqhPljfhtWTVfo73+3filK3+zokJM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921091; x=1797525891;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UTRdNOXjuSm9kHiTvurv+JIgWpir9bOqyGKYnnwqGig=;
 b=tUO3JF+Wwac8CqRsenF1/utLZ2+Jo4st77We9A1GQer7oE94V4uxq+fAb0FBv7G//f
 EerjfqRKXQHX7ibCdetR2mFMj08UhSL3tJHx55YMYCyPMlQNhy+p8s+LyO+tFBCqTvsH
 1M4Zelvmj71+yjrgZ3Ad5grpcJH0OK81/1DgajnA5C4xA2uhczBox4IrCncssHTIiso1
 nab+wNwvAFySEabE+lsuzTHPoSQO/shHg4aJ+Pk1bfUslUOrW6LsAar86wwvH0kiUQ41
 Qsfky4afvDIAMvLzQSR49FKdgJR1kSsavnIkJfL9oiDyf/3vpgwhxnmYcKHH9sIA1UIM
 Wo+Q==
X-Gm-Message-State: APuU4Z+1MIk+lf91XYj9mGVI6iIywRkc74lQqkTssfKT4CuvdymHs4mG
 rqiMEmOhWSxHLtj5Jrrssd8cbEhGdFtYA8ciJmuN3Cv8Qpb27c2h6LD96NAHQxxSaThqmTdCsM9
 lm4KWhKgmqM41
X-Gm-Gg: AZFdTZcJ8dXG/1+G0QHZ8oM9CHnx/VElCoGCOPWcsHJTIpp7FbVhQQHyWoueI7Tq0CP
 AOKIxlIZUUYA1fABtNVZzbUDI/IpDVGIYhOqizvwllogxPnVHEhMe+p8/9OIS32XINgIuaIkhur
 vYpGtrWRADY9JHsxsNf4gtka3UTjRMLoz4bSxLFBtlyas9K/CqQrpO8EdN4VISayRAZaCWhdGNW
 yrQh1b3P47P1F0kuqv8EQpCXCZSohnRJjhxjlFpH9IiQ/jafyhDTAvtQI9qqo+uSyf95F4d7W24
 RXgjll5QsFTr158PhYMkMlDMH6Gdhpn4OfPMpCtEGExTE2bQfWmLBZ7VfgXAin/30YKPg7Qe1Jl
 iLEVATbXU9L5xWUonROaAUksFqTQqr602i6MYcAPFvThOq2ZwwE+lr+Ha/R372z357mRvk8s7JU
 PP7PP3U7lfeRUT/Ti7Gl+XmcVeg8nQ6/wjIbyvmhfcrst5Bc5hZtTgChndHzwuYJ0IOeik/GSbN
 OC0g0WYCVs5UonFMq0FHgQbbi0Z1buyQRO8thFEKLw0j3VJpzVN4qIMFaJF0blEA1XOC8fY7yhX
 60GC8ztlfzm4CxQIr/R4R523VpZ5/5suURHVltkJfTzZ1SX8nvHwnN1P/cceGkdrubCDufgDV0I
 lJlIirmzlBk0FMuiIwACH7pxfAjNyODI2yRek2vpxY0iEERHIS7UXj/W3EImiPjkXpNoq6Qx9VD
 tH1ZwtJ6KY+t6mOmLBnF3CozUH9U1Cpw==
X-Received: by 2002:a05:6870:971f:b0:4e1:3fdf:8dfa with SMTP id
 586e51a60fabf-4f510c6ca68mr5687402fac.15.1796921090584; 
 Thu, 10 Dec 2026 08:44:50 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4f7fb6959a5sm2125964fac.1.2026.12.10.08.44.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:44:50 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
In-Reply-To: <20261210162800.2986866-1-trini@konsulko.com>
References: <20261210162800.2986866-1-trini@konsulko.com>
Subject: Re: [PATCH] labgrid-trini: Refer to hosts by name
Message-Id: <179692108998.2990406.4771618723788654550.b4-ty@konsulko.com>
Date: Thu, 10 Dec 2026 10:44:49 -0600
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

On Thu, 10 Dec 2026 10:28:00 -0600, Tom Rini wrote:

> As part of cleaning up the underlying lab, refer to the coordinator and
> PDU by name rather than IP.
> 
> 

Applied to u-boot/u-boot-test-hooks.git/main, thanks!

[1/1] labgrid-trini: Refer to hosts by name
      commit: bc42509df9e727fffca84acbf329fc6c4a4408b1
-- 
Tom


