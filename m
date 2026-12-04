Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C6E606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oHpaDvq/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM6zGSSr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB05240CCE;
	Fri,  4 Dec 2026 08:32:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o1xksUropXtz; Fri,  4 Dec 2026 08:32:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0523E40B15
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796373120;
	b=Sp7sOyzHbzi9bTHe6opzzORdfktnk62srQ9MYVjZUpT0d06J0z/15AuU8ePtFNaoqWeY
	 Y9q9Wuu2d+6t2Coc8Vx0qW9eOob+grfK7MFmfShjDI5iFxz1cQeVLbcRzzozs5qIarROL
	 68VAOHhyx5iPArruRpvMjbbPSDeSRFdK2rLomhcYLfa3TV8ar1hR2odfWTi1IqXFTRt0w
	 NhiFZNIUsI5KTiGWn3js677V5Pucp9FLEehc0LgwlR0WaF28y/yb1FWFgUg3oUsb8N7Hg
	 2NpCExcPYvdmNCjeCPk6dH+mD4WBs5f6vvUN/Z6bexQD8Zyb9imPIj0f4hLu9x+wYNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796373120;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QD7p4ar2PuSo1+pAdpifIZ3O0gHBlRPB8okllCoEedU=;
	b=Liz4gmsvdFEhV/B0kIR2pPSdYfxY8wmbz2faprtJU7B3n253k+mbLkjyqAMXzQfMOSE5
	 6TYNZS3c2BPjPqH2PwQFBnrwZhGK11iqzmvCotgxlfnMfXn64EygZdllNLzSRnwaM46/5
	 OuYlgGZwAx5POcEYcqex2xBH3luGUHLk0NrSqrRzJj5yTmUEQMoKiqovzM3jx8lRM0o/p
	 tNjngdcAp2uuZ8hiAO08st05CO1F3CDqOoiJkkxcnb5J/spp1zAZZ/ByXxLb7W/XukLM2
	 KhN52kqyWX48m8am1YQMkoc4OEZvX/B8N10fJuooGKFF5UU7cfi4SGpUmupMJrt32hw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796373120;
	bh=QD7p4ar2PuSo1+pAdpifIZ3O0gHBlRPB8okllCoEedU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oHpaDvq/zAED9n3an2C28O2MuG7aV1ESD1oDbODFOU+CC7YOlCH11087hAz8mppe6
	 xQLIh94e3e6cVWedVOGBRfIYI5hq9nl6xpUFc/NAnAppZLM6O9N+TzCydtJJtbW4Tx
	 rsatVXqWkOULy6E1PCEE23LZseLFzy0Jo/7mfK6oKtNvad11BxZg8NJFEFrjVjxyb9
	 QZQEHemhKLFc8NhZNgDR2AUeAC1Xjyq1FXJe24jVq6oEHgjujXeWlnWXeZZYMA5r8h
	 5l3fWARH7X3FGlTXlLfCEpW+/gniSpoHlbef8im42ljUDrx1WZit8AMW3iV0zbj1Q0
	 wcRtcs2+ptAKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0523E40B15;
	Fri,  4 Dec 2026 08:32:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F3202A8
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:31:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E98564016A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:31:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YOsJdaRNfSDR for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 08:31:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4454140158
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::132b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132b; helo=mail-dy1-x132b.google.com;
 envelope-from=ragaprasanth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=EM6zGSSr
Received: from mail-dy1-x132b.google.com (mail-dy1-x132b.google.com
 [IPv6:2607:f8b0:4864:20::132b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4454140158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 08:31:55 +0000 (UTC)
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38699cf08dfso817429eec.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 00:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796373115; x=1796977915;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=QD7p4ar2PuSo1+pAdpifIZ3O0gHBlRPB8okllCoEedU=;
 b=EM6zGSSrmSpsAOGmqiegdrtkG++dsD2WaocDFfAEelhfYhzw6hoZY9knXpz03o0OCs
 8lxRVRcY3j+3/ZWlx0hxZ7Sh/ryrh8BszCwyWfDsBhCUbFQgEDt6ABZg2P/Qrla2vT0Z
 u22WjGcGumOfVCQV6WCV2CCP7+Gz/D1BJ40tLxn6a7ahurBG7WEo28L/awEp+pBwZ4pU
 6f89l5aBrof3Nsvl3LkKlSJHx3TSxxeqg1QdgvDwXtaEzvLh4p+HB4uLjn79okS0ChRs
 PWQ4thpZauFgv+En8U4dFYMll+Yg4AXAjsfX5Xp1DOxJSVJxbonVifAZkovjr4A0/D9W
 44kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796373115; x=1796977915;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=QD7p4ar2PuSo1+pAdpifIZ3O0gHBlRPB8okllCoEedU=;
 b=yeIzJTMeoFnuwqhCqqNTNb16LklK2tPsX77uD1X2LwoSMW+aqHWYX4Zm/fBFEgRtxI
 jkhaH+AcAhX/C0JJzFy7yrRVxLhaI86kWt185oi9evJ4hh0ZdC/HnNUJBJYSJC/Yr6fQ
 brf9kMRW01mabDx00P9PBfmzTbGyhEjCQvSvJ5s15ilwJPijR6PyGwrgtl0COLMo8Dik
 I2MJJnm1DJfvl7f3ZfNFMghhIoP3zFP+jED/jwUiy7uePOI2bRWPGXkRBTZ24iqkCS/4
 jSbb6GXVLxaHzMppKQzrMXB5o3bJyJtFv4Pv223JEnuo0hJ3GsJrtWZ70WIzGq6HB+78
 WXTA==
X-Gm-Message-State: APuU4Z/yNuzb3n4DlR9m/pi3GxrT1J1vLLH1N/IOmTDT8Z+ZAJe3zi6T
 OXA9K2C/brUsqnWEsHAAJ9t/gOFhPXrYzWL+WNdTGOcgPmEXBB0lQ0EKTh+HHj2wDAhYu/9pTqG
 0ptOckKfTtHVPaoitQ0vWipUTXt2GlOtSpbi8
X-Gm-Gg: AZFdTZci23vhGhYDPp/827suSJQMLzDx2qzKRnC5IyyEfhNR+gfRgL/qhdceoWxx8PB
 CbfbyiJHfYxQ2tqqXNKEEgPsF7YXvN7amHcRxAkw2MBQ+hg1WEtGSvtdL4kQMr+qseySGMGB+cD
 KDBJJlhjh991stTKOcqa0JyfURWUVxbFD8OdLPBkqxx6wdegV3tFK3nsFiTfPp3I5LLUFDMU41v
 Fpuj0IukBXJLXkSgefD/RvwcpSiAWJrZj35CwwYzs2XVv2YP3u1lxAkO3qHqAAuTYJqVDZyqRKz
 BgTEeLsP9raaXzH605BU9ZPfL0HlphBRu0jTomeYDOIPWoYzTlBT/Mxwx/gBiJ0eR4wwPT42bPC
 HIDPx44k/XhKe82LEYVSw4KM4H2vjCrbye+Qna6Y=
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id
 5a478bee46e88-38752199c53mr1602278eec.34.1796373114550; Fri, 04 Dec 2026
 00:31:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202070046.3548590-1-ragaprasanth@gmail.com>
 <757359d1-d9c6-4f41-a124-45802b17e648@arm.com>
 <CAG7eodEfAWAbZj0rW4-DTxV+W96JUFqJf+8vJF+VpMnUYCA5KQ@mail.gmail.com>
 <4ec6f378-5400-4f70-9327-332f27c62862@arm.com>
In-Reply-To: <4ec6f378-5400-4f70-9327-332f27c62862@arm.com>
From: Prasanth R <ragaprasanth@gmail.com>
Date: Fri, 4 Dec 2026 17:31:18 +0900
X-Gm-Features: Aa3M54rmvsuhBrhSlxn40h4AEexL76ns-cWIH6zo7Npngksqbfo8QuYoDa4IArs
Message-ID: <CAG7eodFF27KOe57cfFvmKd2Ay7SXEBTFtQHpnZDZRrtQQ=17vA@mail.gmail.com>
Subject: Re: [PATCH] net: dns: check the A record length before copying the
 address
To: Jerome Forissier <jerome.forissier@arm.com>
Cc: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>, 
 "trini@konsulko.com" <trini@konsulko.com>, nd <nd@arm.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

Thanks. I'll make sure to follow them in the future.

Thanks,
Prasanth R
