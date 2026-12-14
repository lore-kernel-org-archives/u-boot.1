Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BE5606A32E
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yKkQxPKu;
	dkim=pass (2048-bit key) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=T249qvnD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 22B37405C4;
	Mon, 14 Dec 2026 17:40:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hWSPeun5kZSY; Mon, 14 Dec 2026 17:40:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4276B405BA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797270010;
	b=ZCBHmi0D+SrPGxDhFjV623cTBVQvMrjoerfghWPzn5HmMWQ6QsCk5wCNzVBsO6ELKloW
	 tieDXXl9GMNiTAG8oIeNhi4u4f94vDfs8FL0yabhm6fAKt6qS50ROKDVKU8BvDdk6T/A9
	 pu0nXxmD1cu3QPbtkuwMcgu/aeN22P/FRak534S6CwbvrtkK5Cu30o6uLT+osBv0VD0LX
	 7QsM7GttEzI7qrrQjIt1vO1A7MBP/z2xUUBwBZg8CVKPudWGch9lYWOjnnlKQ7ic74YLn
	 TmTQ12z/1dsdLChaw3EZ0c2plGVCo5Tl4gVmMK0t6Y3v6XvLn+uqIvrfDY6+QBlRpdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797270010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Infomaniak-Routing:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RicJciaRYV2GMKHeNasXGJI5Yv02/8YaupQ2vIDzKug=;
	b=A9LhmORLPYx0waEWBWvTbb/a+NX+JTGdTEQCbx5haFK5+bVpofhdNGRkicj43hMNgabn
	 OZhmJcyiZ4TMFvposIsqNELU1E+ToZm4X1EcieS4Firw9M1SglgkPOftYsI+I8b9OPpi5
	 uI2rrsX8iCb1PqIsQ1OpS51Vuj/xatV70Vrz6m8vwpF7LwF1Cx0O2Heb4TCx5vDwfmerP
	 R6j8tVZgkh3lsXBwBKF28Gjr73hqEsIi8QAL86E7LJH0fTNvS5hV9rE/9juTZ83Dzy22O
	 IG2t13UbS+aTumgj/B29PXGP0dbp4AFM9YGvN1kUDXglTsklCH6saUfVdx49KChsUmw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797270010;
	bh=RicJciaRYV2GMKHeNasXGJI5Yv02/8YaupQ2vIDzKug=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yKkQxPKu8z+pubLf9pX6l8ld8D4fe9vipH6YDyY4nVp+OQwtHx/EEjnQYJlvGS/JJ
	 rsbs00SBNa9ORD0NClVb6BeYcjUeLv8gFAYg5eDhqEsymfZN4MakuuGe3dA2EffDj2
	 NBuGGTpe94R0O8OJ64MgtSjfZW+WrjIIchNvqIkZSNp2eLV8QBa8E5igTVhC7szlQZ
	 FxxgIDmftwu+k0rAjBqG8hBYjfc1vRGVktNN0gdrBPsQe3zweXR4BuZflJxkG2FK1n
	 cbDLM0+7L7HPL41b86m6cdZH8qEf1AAcXWx5j72CzUvKvY/PrwAMc/7ULrLkHyoZ9v
	 0EGA9+jrhtF7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4276B405BA;
	Mon, 14 Dec 2026 17:40:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A357AD7
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:40:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9424840076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:40:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 78vtEeyHYkyY for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:40:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 29FC340048
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=84.16.66.173
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=84.16.66.173;
 helo=smtp-42ad.mail.infomaniak.ch; envelope-from=u-boot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=T249qvnD
Received: from smtp-42ad.mail.infomaniak.ch (smtp-42ad.mail.infomaniak.ch
 [84.16.66.173])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 29FC340048
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:40:06 +0000 (UTC)
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch
 [10.7.10.108])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jp6rh5GqBzrn0;
 Mon, 14 Dec 2026 18:40:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797270004;
 bh=RicJciaRYV2GMKHeNasXGJI5Yv02/8YaupQ2vIDzKug=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=T249qvnDE1GwvhMIiXzaO++M1EEYa+dS5G8KieCOuv7cSUzdBc0nkTc/iygOqFrI2
 mFlCF746y7mvDG1NPZRK0ba856JDsEYRohM8M2zsUHjRCmF0sgIDQR5GHHcQRNPgQY
 MDGy3ImtSVWO6IeqpmvBWPoqTB6/SP4BusnXvCUxkKIJ9+dEigJoYTd3OHdVDh/4KM
 d8YYqNpVZ5uxLeuSzI2OLJMr3JhVj/NGV6W8Gv+mVxvcj5DpyGYqE3NNUWZoELup9p
 rmWXDtY5WPQ/fVIabBUsxaCvWckZ+wQTOCZNf4G1cF9lZVvykYuezoUOGCCLvRcQlT
 vqs08HD4O1YSw==
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jp6rg3DhKzpQ9; Mon, 14 Dec 2026 18:40:03 +0100 (CET)
Message-ID: <c044c091-ff8d-4c25-baee-f517c6e327fc@0leil.net>
Date: Mon, 14 Dec 2026 18:40:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mtd: rawnand: rockchip_nfc: set mtd->dev instead of
 writing through NULL
To: =?UTF-8?Q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
 =?UTF-8?B?WWFsw6fEsW4gQ2Fu?= <ylcncn@gmail.com>,
 u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Kever Yang <kever.yang@rock-chips.com>, Simon Glass <sjg@chromium.org>,
 Tom Rini <trini@konsulko.com>
References: <20261030073705.164572-1-ylcncn__22449.7708653629$1793365203$gmane$org@gmail.com>
 <25797f8a-40c4-406a-84f0-a494e73bc5cc@gmx.com>
Content-Language: en-US
From: Quentin Schulz <u-boot@0leil.net>
In-Reply-To: <25797f8a-40c4-406a-84f0-a494e73bc5cc@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hüseyin,

On 11/1/26 10:30 PM, Hüseyin BIYIK wrote:
> Hello Yalcin
> 
> I can confirm i had suffered the same problem and this fix works.
> 
> However making this exact change reveals another bug in mtdparts. 
> Amazingly it worked with previous null pointer implementation.
> 
> Same fix as yours:
> https://github.com/hbiyik/u-boot/commit/ 
> efd3e40ae90af19de824fb8e5f66bed6e70cf4de
> 
> Additional fix then necessary in mtdparts:
> https://github.com/hbiyik/u-boot/commit/ 
> e238d03fa50f4f46e62ac3eb264f5f8940024759
> 

Care to send us a patch?

> Signed-off-by: Hüseyin BIYIK <boogiepop@gmx.com>

What is this signed-off-by supposed to apply to? Did you mean to say 
Reviewed-by and/or Tested-by?

Cheers,
Quentin
