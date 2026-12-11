Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63017606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 23:25:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jUQl/yNS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Mb4u926I
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 228CC40C3C;
	Fri, 11 Dec 2026 23:25:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NhmhoFDu7Lro; Fri, 11 Dec 2026 23:24:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D6C640B45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797031499;
	b=TgqtrcPbk7ElKN9yejVwGTGb1JHKWCTmMu99+m9f/bizqi7N7dc8nxY8/xy53XBnoZrO
	 30fEP1HB9riq6ndzPCwOaEQK68/M1PVY5CW70k3ER8fq37aF5JP0N8tdCQDtcm63R0X22
	 LG8yxXwWdDMTSyK1HIEHO9WHUoKvpi/fjwmTN9N85MbV7WoB5PRBRSvgWWX0dEoLLqTOX
	 CinInFumSUpozn1mWoTcuyw8p4iQT2JG01fUbfLjUFAKqoCrK0MIGwzzVznJ9+idgkkFv
	 PIyFnj28MHkPIl13N+HbZQJHsLcC3/+Fz3RE7sPhHstm3ChIhzbcDoOzFrPLcZKG5MQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797031499;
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
	bh=xtPwbvB64dlHGRS+ayIGco7Arlo47bBzdECr0m5tbNM=;
	b=op3d2k+/QTVxWu10ZPVBXa5i3Pe/QY1iIcMow01rYZL4OrRos54Aj+O0mkD0eU3caUCs
	 lkuDe4+L6KOf8hdQxwtNDJoi0ZNL+puqSuL/ptrdEsoitwEb5Dr/HCGXJiWUyMkZKlWQt
	 dJ47p568trddvMmtMjlAx7Q9iMr+m3U0gjYxKO11WlHvOuUaw4QZW2Hrx8o7QAPhCRduh
	 oBDuYu9Dneoh1fnq6ack5A5o1vWJMPwA2kuQ34p0l9OSbCNCLeUl5IxshyF7MiC7j+0sm
	 VG7Glb8xcOuewZ6tkAMznwFCd9L01W6hBsDgqTWbLzvTNfExocnT7sdioDWG+5Ha46w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797031499;
	bh=xtPwbvB64dlHGRS+ayIGco7Arlo47bBzdECr0m5tbNM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jUQl/yNSyXnvNR8Mr70edyjA1C5wJEucn6gjfEfrFNz9wSen/D95pxi0MI+6+TyFu
	 7JAegXtuNF53Z9MIcsRs3gjG83VUv7OSq2kGjuf5Ae/37v7/q+cDu/S2PRF9fseSqt
	 Nk6B0uuYGcDuKckz0SdaXcI6jDe2mEwJCMJ3LHVmsvpKTnvqbw7Sy/iFzDBHHhos/R
	 CmHLr8ExwetXoKEbguqcejnbCUqMuY4/RA2/UCe5SpG6rhtUczfivBeEAAw+8E1f4b
	 u6nqVlkoTbs47LPw9OkLwr6G0GqAtA6PYUMpUbznyo3WBGuFgb79IRwy0bK3+6rX/r
	 Box/AV1dyDrBw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D6C640B45;
	Fri, 11 Dec 2026 23:24:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EF5C5372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 23:24:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EC3D840149
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 23:24:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M0gZlMW-dmNA for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 23:24:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3E2A04007C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Mb4u926I
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3E2A04007C
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 23:24:56 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-843cf077f10so1643642a34.1
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 15:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797031495; x=1797636295;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xtPwbvB64dlHGRS+ayIGco7Arlo47bBzdECr0m5tbNM=;
 b=Mb4u926IUrP21soFsiVVZsZ7jexNOUy/ks6Vmqdbbz1WIySkqxVicRrHFG8hNtiDec
 fwI7FueYD0+rxeogLysyA2Mi0U5TXH7WkSUYlwuQggonfdsvGtdLJdoVDmOyjYqzZBya
 UZJZAKW/cuv7jjiQl+jrrGyIKC7NQCGl1KBMcoU6aqKRFhXoy0LZsdGtGVCb+bVuH+qD
 jfvGxEqpEf9ZZAoHfGhjypklC3wwh/Ifyk4bmkGkmAT6TfQ62oXl50ulA+i2X2J2RoEu
 yTPDu3IJwsvYIM75s4c/u7jfVPhBl/k3QTaKRsgRV+7pp9c/TgQHornA/Ic82vpAH5v3
 YVUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797031495; x=1797636295;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xtPwbvB64dlHGRS+ayIGco7Arlo47bBzdECr0m5tbNM=;
 b=GHeRR8gA/eZPDcC9z+6V5JqyZr6iRZ9oYFAi05e9RjKqOl5G0YJ5fhTNt/LJsmDI6r
 J0yCVsZJ9e8TS1gBb1WyhqvsuYoNX/Uq8r4V8R/4j/mRGc1CHaYR1wOc1uu3Nmd2MpGc
 3jmUDZ0ULcUi0G0NYsxJHjcSkTxIZa2IGG/lU8oQsUyMNIpI503gPwfwPh49lYMRpqpr
 3Pz4ISucp6ykc8WCwaBs9jeVwy28cZLuQ/z9R2v8WGwE1H976HSoS6oLZTn2wtmW6vvI
 pOK4IWwnAITehxGx3QFphK4wxm+YrlDqPyVzSry9NmdC7wkrc1h7wrhqHgt5QdXaFApL
 3FTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEXS31u02fZ//AcUJRhQ6jWmWmvaL7otOrVqpqdDPrxZ9eNP+EFT6cRWZXOCD5v5kOAkFva+zQ=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9EXaWd09Y5z/PxX8KzSVXfjmPoavNKP8wNj2/5xsWQEAq3Zo8L
 /dJuz0m/9YR1HTGiyFJWxhWJRSAJSIyR218BRwYrfaD2ayvrGEv0UQ0aLvYllvImGAQ=
X-Gm-Gg: AZFdTZf7hBfIX3epFE9MHos3W/OZP41wV+jeNFtnJZSwfMvbDmrXw196Li6adiHxdlx
 qSv/PQp2oijlNvVKtel9eM5K7l7/5WJYx5MTDrH5YNrBSVetB5pasAjDySY+Phu7VgJNbV48m0P
 7u9qdWlw8iZPfhhqv9xfUQpEnnReokUkod39fklsl2x06DsGWGytClOuk/7X+gXSm0npYBsgk4v
 GAB4iwSiIanABgM12JJh2jCdwf4FjtFLDJ9SsIhcwezA67HkfHXIyA/uuS341weaz3obzEgXbK3
 ZSel1aY+8s26husRRaBYytUaSbATMDinsuWkdprWp72ALAmGT0YHIlqAc3N7TTGip8aHA0KWXFC
 Gd3sOPs/Oijt2NcA2SEAhzCnnWGH+fAwty1/i4KeTOw2TBfFbG3MwdH5BrQrQ4/HoPqmdCFEna5
 18GrPps5nN8U6PZihyfVK3zNFi++GrCiX0+w9wUnVQhKLxt/N3X5mXV9t1vhP6DNThcZp6X7ZZp
 YpysRAQIsgkQadNt4m1Kpjrpj4mBkukwUkuUegT7GRr8ulgU+HCYhdz+54aRGlDy2pSCWL4LFo5
 h/TA+/ABEKSFeoAEUAVRKjIdGd29864E6OVA9YgMMC//91HezY18GdPt
X-Received: by 2002:a05:6808:6801:b0:571:ceaa:3e16 with SMTP id
 5614622812f47-57fc5c9859fmr5495038b6e.0.1797031495454; 
 Fri, 11 Dec 2026 15:24:55 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57fe71bf3dfsm34769b6e.14.2026.12.11.15.24.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 15:24:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 25/29] dts: support applying DT overlays to the
 control DT with OF_UPSTREAM
From: David Lechner <dlechner@baylibre.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>, 
 Patrick Delaunay <patrick.delaunay@foss.st.com>, 
 michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>, 
 linux-amarula@amarulasolutions.com, Tom Rini <trini@konsulko.com>, 
 Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, Yao Zi <me@ziyao.cc>, 
 u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261203171852.62649-26-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
 <20261203171852.62649-26-dario.binacchi@amarulasolutions.com>
Date: Fri, 11 Dec 2026 17:24:43 -0600
Message-Id: <179703148319.2113561.13722346769467106577.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=456; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=TNW1U7t9w/mCB7R8EWcd717lwnjUeE7JdbjYB+7uaek=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHIY+tyw6AjgGBTf22aSFnnA7rkTCZ3XaHBrJB
 LND2sVHL2GJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxyGPhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AYtEH/1iBUej+X9F+qPs1eykH3KhHRLpWUccmmRNb6OK
 WauHjzEOy86UMd/1iMXNaHv/CkLCQ8cH8u4H4qnpqlTJC36NQRHaariJijKJKTWiMDwiZs5XNm0
 tRrtJu+SI2xkpaSItwZ6ahzM7oN1IKTpRAx4OGAW/XsGS/CPzF4iEcCATwJu4Vu8X4ns9lHHh4Z
 lgKJ2LBcsjUkXRd/9kP17aoJnA1+jg6LnO/CRqa7KUutUcJzZYbYGTVJet2OEVXpv4EjOBLjt3T
 h4ma+d6zhLeUfrNGi2GNoTz22P+YUXMs3xig7rUB0jLXGC5AvC5DNtY/K9tZL6SUe6nlLOcPER3
 d2zM=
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

> Extend to OF_UPSTREAM the support for building the control DT by
> applying DT overlays to a base DT, so far available for the DTs in
> arch/$(ARCH)/dts only. The upstream DT overlays to apply are listed in
> CONFIG_OF_UPSTREAM_CONTROL_DT_OVERLAYS.
> 

We would like to use this for MediaTek too.

Reviewed-by: David Lechner <dlechner@baylibre.com>
Tested-by: David Lechner <dlechner@baylibre.com>

-- 
David Lechner <dlechner@baylibre.com>
