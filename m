Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E764606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qab+GfVe;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=LhrWifVI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BA13606C5;
	Sat, 19 Dec 2026 14:50:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4lhBW9P6TrAt; Sat, 19 Dec 2026 14:50:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EECE8606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691845;
	b=gKYF1L7ibfU4yDw2xmSZeJK4REXk5lVjCi2XxfnzEZ2GQfJYzKJG3YQMIJ3CznBTJQKE
	 9stNhjP45fSAOX+NRo6qaHPtMOmfc21cOidwTPik2AWSzXuQO9RA7elCHRzq9o1UnuESA
	 UrUNAc0KHF77Akm0IH5Q2d7FnxdLF2VCcRom0hKdcvLpgxrd49Si5N8CZnAD2CkA++mTk
	 KL4MQZOmfZUQ8gnLj5gkZP6abMpirY52KxbI4VeU4GdLgl8eqTqfhPvGYeEwaopIQBHtq
	 HpipZucqlq08cgriYh9rXXN5nx751zcCLiHgBCB1avjDpxOEgFi6bnxUR/1Ysim+LTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691845;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ev0vhS7smViDaNFNFgL5R82K2o5mvdULU8a5nrv7coA=;
	b=Q+FhZac+5GwCdMtOg5mLEe99fQYoqBxo509rRTzfdfKWLCvpR+XOg8YfKanJMCpdaxv0
	 hXFI5r0LFKphN60d6iLGtw98J0ZmjAkjTmc3F5oi/vVIDtxo23+nuifFD5D4dYDO6rRY9
	 7Tjz+QgOnHwM9zN9syqXXI6GT2HWHPX/pi18vVgn8jj3rcAFVtGnYK+vZdOXEvNAOGBaG
	 0Yd1izYl1izDwUt6DuSD3Ly4cDFAcT+Ve8uBTS8YIEnRGNxV2FZ1tr7v/s15pT6u95Yhh
	 XHisCLlsesicRc6vtPlMDZMta4T65U9Fhhun121QI/8WYIrb3SkYgDe4k4INMkfeItg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797691845;
	bh=ev0vhS7smViDaNFNFgL5R82K2o5mvdULU8a5nrv7coA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Qab+GfVejAYXx2vhjw1W0G/MPUjRfTRE0yDHw+37LmLI/W11deHlt5U09cuWeib4O
	 GEyLb8a7m6ej8CsdQNbXzi4JZBbNrD5YKVEP71N2Q560/WV9MTg4a5DSI44j5AGZoz
	 DNBhxJKfixRvhkABV0w9rkFw87GiRI+fGqTSsrKRzVhXbhDQRX31MleuJlRb5eovcO
	 +u9Ny7MS1MdQtU3WD4Ax3VEYB6Nyn3UkUwTRRcX1d9FJQSIWMlOKkvCyJ+nlZ9EKyw
	 k/b/2fSD09HP1uJFJcWeppIlxZWqnCKz9cNCxemDy/G0QBAYSec/B4OPtU20O/4pp/
	 oH0xFgOPt8C1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EECE8606F1;
	Sat, 19 Dec 2026 14:50:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 61CE9F3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5383640C24
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w3AGDgrryARr for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A0E7440C1D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=LhrWifVI
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A0E7440C1D
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-865d82bfaecso1821387a34.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797691835; x=1798296635;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ev0vhS7smViDaNFNFgL5R82K2o5mvdULU8a5nrv7coA=;
 b=LhrWifVIfg8f+k/ccj54xAtEEGAs77jXK7aSk1bXFDQo2uTl8RPKU58ETu3sGI5+HH
 YbAa6+k6SZqEUi1/uS/9x6hLTUmbacWiugz3WzeJ7adsTRXgia0aCTxz4a+wS4tsG/T7
 D9kZhC/zDWDhgkQHUnMkkhfjCOFG33GUieTn8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691835; x=1798296635;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ev0vhS7smViDaNFNFgL5R82K2o5mvdULU8a5nrv7coA=;
 b=WqxAVWwHUo3MiB/vXmxACxxLnzH1GCKZq/GmgVA/TH5iLmyRWAw7CWSqYNZXxheU2u
 1UMlvqEF5bef+lykhCLL2yiVA1b/mY4Tmt736iblVWbgrxA+u+QrtgXZamacHZPiJCFN
 2jqf7fFuP1oXu6/WDGflQTIxksXF4us3sZqRctTANy6sPt9ITGuPBU7c8s600n1mVClj
 pLHhf+Ds3BwQyM31o+fjgM2gMrTVLcG96k0iIoGfmpj+t+aNmu2qYvLbr5dwNj+Dx8KG
 SKe0dQh1xBsYReNpu0dvPPj64iK2ne5Bx75JjKcQDoDDDua5bJ7M9kwkTK+NWOx3PR5C
 SiSw==
X-Gm-Message-State: AB4q+uGFSnsy0FSbEj/yA+mX37erDkAC+6C4YePUpLyRxyHmjE9L1WcL
 P+uQi/liiJP/ZmpV7eups0egoNuZPx0rTgwF8MNXkj1aKv2lKmYpo2xeFpmZPWb8wA1H7+ZjWp5
 04DwAH8BWs0RQ
X-Gm-Gg: AZFdTZc65rhev/+97OK9HDoJUlugYmvyCgV/5Iy2BSMLv1RZ/TMi9fL41fpAwnOQEiG
 IW58ERK2A4qm8HLhIynf4FTqyPzxcXSrIxdSccBEbNnCE8CTnQKJiDVWmSc2L0ti0PIvj7CbhtN
 TH5mrVqqfbWOxll6TdsBmbmzx5nZCedbPSz1jJyZydr32XAMBwdYjh787M/gHW1J2Zqnu7kvnpR
 A3y0Ur0MRkd6+OoTQSl1gFMcBc88kC2a9R/QRHE60t4i0Xu01bokGTdbnSkgJQL12iPASz7fEV8
 m8damD2Z4cB6t+YWLFhvt/GsfbIXQhqsbH5cvb2QloN0gKg3eJzcQcfajeryu5mQiknRstoD68c
 wwhj5vjFsqW/b7vdc88/Tm0aLN58DsYHgdsdLNeit8eG8lhPqAWrSlRzHxGwY8KWAV2iu6PEj94
 ukbOV7HXmoEfv/o5qsAqpOxQs6ARb84J0CIxGfESMOiFWxvgxTP795qu9oKyuNVCyCUh4w/WI/g
 V9az2KlLTlVszp5IXTjvJIKKyBKEfpGhkoisTmFbfguqMwFkbRnvx+n4jdy2WsTqkLPHhIr2FJJ
 Js3SNFMWaqWL7JdTgPy1Kyziw9977dxvfWwoX6SuyaAia03zTmd/YNaJNChRfm1gL3mous+NtiR
 vLtTOMd9DKBr+HWp9MwtMt5Uu2bYiC6miVCmgpLbbn/Feqy9dwZsEl909Bio5s+Fg4DMYNdModa
 T51gXmxZhpi5rvzPy0Z+jEWXvATnliJDjWypXdCyVRsT/79qVKWbU=
X-Received: by 2002:a05:6808:11d0:b0:572:e0b1:18dc with SMTP id
 5614622812f47-5854195b2d0mr1486129b6e.22.1797691835260; 
 Sat, 19 Dec 2026 06:50:35 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm1323205b6e.8.2026.12.19.06.50.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:50:34 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: gsmecher@t0.technology
In-Reply-To: <20261207075445.2033253-1-joshua.yeong@starfivetech.com>
References: <20261207075445.2033253-1-joshua.yeong@starfivetech.com>
Subject: Re: [PATCH 0/2] xyz-modem: Remove two waits from the YMODEM handshake
Message-Id: <179769183446.2134190.8403409450515255615.b4-ty@konsulko.com>
Date: Sat, 19 Dec 2026 08:50:34 -0600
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

On Mon, 07 Dec 2026 15:54:43 +0800, Joshua Yeong wrote:

> A YMODEM transfer into U-Boot spends several seconds of its handshake
> with neither end sending anything, each wait lasting one
> xyzModem_CHAR_TIMEOUT (2 s by default):
> 
> - After acknowledging the header block, the receiver never sends the
>   second 'C' that asks for the data. Senders wait for it, so both ends
>   sit until the receiver times out and polls from its retry path.
>   Patch 1 sends the poll right after the header ACK, as the YMODEM
>   reference and lrzsz's rb do.
> 
> [...]

Applied to u-boot/next, thanks!

[1/2] xyz-modem: Ask for the data blocks after the YMODEM header
      commit: eda2469d6c2e13b0df6ce38742a7966ecd675a3b
[2/2] xyz-modem: Do not wait for an idle line after a header timeout
      commit: 0c0eb1e35cd30fa33bc2f8142fd112ab6b049bf3
-- 
Tom


