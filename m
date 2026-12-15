Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5FA606A32C
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 15:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ztfKeWmU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=btP1SkQ9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9DB3160BFC;
	Tue, 15 Dec 2026 15:59:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J8aLgKNgksTJ; Tue, 15 Dec 2026 15:59:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0688760BBD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350385;
	b=S0mjK1QYHPm9wrRVBGbb0B/eRLlak23HliyRG4xNQKGxltEa/73/fVwsNfuiIeyqfnia
	 rGo2zwZSZ/Rlnx52q6OURziC+gI42jNzpT3idE1LV8vWi3IP6i/qnV25mtvl8CtlQACPw
	 47kg5EyPHWdaz9v3Z4+V6SVnLzsCdeHYZfAkoYxyPoio1ayAFVQOsSOni2k9Z/O3Ojmcc
	 7lcGHAVzWG4iOxLYDw8FKkthUShDqmT4ghL95rY9cAxZizSdOjp5iQRMv/yDT3N6BA+PA
	 2XLbNf+KxzbPPQvBZljBQyG38rQgKSEFYw8SBtNQFIrZSEUaVBE6bqxDSPmmff3+ilw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350385;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=U+JQ4bjP7KC6XHuc6fbcM15qmDc2vsu2WhdFzIJBTNY=;
	b=GHZzOm4rL5O/Uuu685LyAKH9iDJKFSLo+O1j3If3MGGO0BPAlQMJjD16NdjK+S9yd8/z
	 Xh1bI4dnAQ+YVX0MiNHx4xS6oYR5CuX9rJ0K4F/vu2otXxtrIkkumgLC7o5EAQq+TfPL5
	 v+Edi/Qzsqm2b5MDb2ajCH6BYTQcIiErfiqiSTd4Krc5uhQ+aCbp4u9OuW5yZ5taOme7+
	 sS9dpu2+0Ia08s8TcIx+tM/vOk8NIP77dkDUdgvJXPEeH/BJ/U8XmFej+viA4TlXmw/32
	 WSoz18vTTrmYEQRrmbbVjv4+wMBqCosZs918b3dxqNzSTsEmR1FLCrL1r3xZ22vC1tw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797350385;
	bh=U+JQ4bjP7KC6XHuc6fbcM15qmDc2vsu2WhdFzIJBTNY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ztfKeWmUwNLKNdLKdY59koM01NbvZf6XbYQ1DUM40E9FkuSoB5NFtwFYDq27ueErq
	 D8l29PeAgFX0Sril0yVCWa1POFHuy1KcSrH7APs3Acel8x/VnMJwek77oFqJSGJSe4
	 qtfDZ6i3ZcjaFxNoK8ttRMcx3pTUweQrukx1CCgjt7yYnDtiLNFctN41OY4pAXiDWQ
	 nGZirp/ztnc14s8kxqxQRgqkiAKDgHL0FuRJrJkLe+TmlWQuMtQ+pBnft5SPw3X4N0
	 PZy6EBbRW0JQAcokzPBaCo3SY52yFWZONm6WYNxSqeuYgIJEu2Nq/HoSCLbUFYdEVL
	 DTQHidC1jM4bA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0688760BBD;
	Tue, 15 Dec 2026 15:59:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 29288364
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0EF7B810F7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id US76Xrq3U7es for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 15:59:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 57DF281067
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::335; helo=mail-ot1-x335.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=btP1SkQ9
Received: from mail-ot1-x335.google.com (mail-ot1-x335.google.com
 [IPv6:2607:f8b0:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 57DF281067
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 15:59:40 +0000 (UTC)
Received: by mail-ot1-x335.google.com with SMTP id
 46e09a7af769-865d82bfaecso499607a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 07:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797350379; x=1797955179;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U+JQ4bjP7KC6XHuc6fbcM15qmDc2vsu2WhdFzIJBTNY=;
 b=btP1SkQ9KimhW8LCiM9LBSAGcdSr3d2HHE5NrpSJm9j6HNGpYAKduoCb7t9ZG4gru+
 /cC+3UCEt/dDELLZFiZk8xqMrctFEFpaI8vObnqcbv+FfNSJkwkSxMGzmUsB0mRa+SMS
 VW81LdsqeWujIhBApFziFHaleS4Amh3ctH72XG4tQeNtqbwp8mJZNvuPtPJE3vRG1MIq
 i7YdPLqkvdzPEqFaxICOHZcJfD9NwU2ZKrwae/ixzFgFJtWgvamzQKRLQKCzIOWFJmB2
 ZuABKzyZArmvTD/PaKwzdaDRxmAZpBMeKzhWe2sGvrkmItsL6E9F5ofDpE9Ljs69MemG
 PT+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797350379; x=1797955179;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U+JQ4bjP7KC6XHuc6fbcM15qmDc2vsu2WhdFzIJBTNY=;
 b=SJ8QnTMt0U03wi9fyQB6Qzwu0/H7yI7Mok8dP/I9Faoc/MpvubUtfIuCS4gImZIcln
 OHH7pctAAyBaDUFXCcRPcEool/mTWACiTIroLTALvXtqxhYPz9uiyMEVnyI2qYSGodTT
 OhVZ7KSdHnW9IdcaOCEXxenk9ObnoRnmfsf4VYTgqQ5EtXWCR9QeaFrXKqL/2On1Hdyx
 2cGbPEqlRWxPR913zBF7InIlP3PuU2AOTInQdzTmLZNWKDVPJ5bbezh0UHThi34jZ2If
 FZ1PO2K6fMLegMUMHK6lipInrsQgZ0jowh3MRKJiE/pV/tw1cKfzw2f7UK/L1r7U4wCM
 ob4A==
X-Forwarded-Encrypted: i=1;
 AL+hErHDuM9A5CouW45oi3e7Q7YnUA+b730vawI2QE+QKZYuOYqRrJYQH7H144LavP5a9p+PS8g5oHw=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHnYTGMpok1mPVOdrxSdjMuNWCLfp/b3DkBT7VFtbBugkJeZAdP
 H8RHlUUzce2fF5ZJWyWurrl0sFRyeY1GBmDk9aCKrMj/6l6vWRbFeBfQDsi3LGfhCMA=
X-Gm-Gg: AZFdTZeltTeXhPiRsx2aE/TN/TnuMWo11b3beWlJJ+a1lXLGXmBtwLWWyVvvN/TPQga
 oA2feWIIHn5K4fzR92Q/qXR+IhB2RsPq2kik7dtudTfXh9D2s2sleBU/q4Mim48XFNf83nP3wXS
 HMJ5X4+h+4Y7UM1RI9jUpQ3qQfsfR2yXOvegEmbPe62C3D9YbQWGMAlUt3WH3BOTSF2L9sjZ5Sc
 mEX0yltnt9JMbUVP/yeS7ChGRTjD3dAgLq8WKgtFdKOIA1fNQVs/kIUPLgqZjML4enuJRtb41Ke
 X280MTwgKoiyBikIRVFuqw6vY7sCWFxN53ohupNAMcigDaficlz+WwHMUfzAG2JOPn7ghTgrK3Y
 qxxntkwNtbj+mDe2LlMVmrZxteU23nwWZKBgfDdFhOilI0VW58uV1zUwaQ+HpSIg/Jtztd4b/tF
 N0w3CBaj6jXwXaI09kHPyazDuf62Qtw0K36hfLGE8g5HuMc+XworN6UnyaMY35lHVVY44DI2cRQ
 o5bfxRuu6/SilE/ycxloy3gK7hlC5UAEsoNs9Ds7ga9yKdyJf/LD36jFbx9TXbmzbKwnSN88aqP
 W02s2gCYTBA63RQiK4RuKTrMSeMYvCvQ9UIErxQH+m5W/q4zSiZgyok=
X-Received: by 2002:a05:6830:438a:b0:81d:c548:292f with SMTP id
 46e09a7af769-86474fa3be4mr9752970a34.12.1797350379165; 
 Tue, 15 Dec 2026 07:59:39 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:aace:f8aa:bd9a:c085])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961dd837sm2193217a34.19.2026.12.15.07.59.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 07:59:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 5/5] binman: test: mkimage without engine support
 must fail when requested to use one
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: Philippe Reynes <philippe.reynes@softathome.com>, 
 u-boot@lists.u-boot-project.org, Eddie Kovsky <ekovsky@redhat.com>, 
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>, 
 Enric Balletbo i Serra <eballetb@redhat.com>, 
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Marek Vasut <marex@nabladev.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261210-openssl-no-engine-v3-5-8c7778864ed3@cherry.de>
References: <20261210-openssl-no-engine-v3-0-8c7778864ed3@cherry.de>
 <20261210-openssl-no-engine-v3-5-8c7778864ed3@cherry.de>
Date: Tue, 15 Dec 2026 09:59:15 -0600
Message-Id: <179735035581.353028.6843348677185674617.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=394; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=sjqIzotulKscXT7l/IVrh8ifl1hCm9Kpv/GtE4o+OKo=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrIWPilQW5P/I1AOmANFYxGVX1ZQpb+pRB5wHLV
 +F0WbRU2jCJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayFj4hYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AwpwH/ibwdxUPPJYINZGGWLI5th4uuXy1sPerqcX2khC
 I4hNBIubCebR7nBkAyJNNKiNuzC4aYutgWr0DHroxhkkySK1lukSOK82oJJFBEcMivh+8hghExK
 OGDzXKNJNQ+2xJ+8M8/e8I/ozReyif4vi0Na28++e86qeRwwpEauASx/YGWgbsiw8zUJz+ag/qF
 /X0NDMY53j9QdikvNwxpJCANaHQF/7XYZgv5vIUrFyY0SNqJgFmUk4e2alJM6aNR6sQbuunRSmQ
 pr9RL7M5EESZxaQq5u6Wel3PMg+EgZYW1kZ+3I15/LaJ05B8JICr6SMlnjQWDASq+5dli7M4a96
 IOXo=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 22:54:23 +0100, Quentin Schulz <foss+uboot@0leil.net> wrote:
> Add a test to make sure mkimage -N engine will fail whenever mkimage is
> built without OpenSSL engine support as we do not want to be able to
> silently fallback to a local key when an engine is requested.

Reviewed-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
