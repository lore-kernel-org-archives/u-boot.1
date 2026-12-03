Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C1B606A68E
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=djGpVGFi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Ouxm599m
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 71C6361ADD;
	Thu,  3 Dec 2026 13:56:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TKh2lky-kx8j; Thu,  3 Dec 2026 13:56:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BE98D61AFD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796306172;
	b=p6qvK6jDrVTXOmwUJEnM7V3ZnrHtOqxyzGKzq801S+LMYguPNFbtURowj2fS+RtrdbBA
	 A2LBQS5I5RWk65b3LeIL/AXK5nJwfhKQ5ORMYWc3undXWxSFndpkoJztXLZnzgm52UiHT
	 GYZfPtx4KzAayUxLUTaeNfxTP9nJx9UYDlDk09amu9fBE0NW6tH4JGAkp4X+ulphAnnW9
	 Kk5BCAEGNJyjmTkjDsFjO4vMbHac7hwcFdicv/PlUC0P4fVuGP1OabwhHUx119wiuz8KM
	 wE06eFsG4alO/PKQTuIR8omVFrTsD2R8mcVcQdH6g3Ke1PUf+NI5/hn+WwcX9oKez9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796306172;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Lp/kLILFmrdUMS4oG2/Sg1gIlQlT4J41f9mM3f2Usx0=;
	b=nR2asl+FCyEYnQ/TMP0xbIyeZyarKBVnLe69iuRh185kdLACiYRqvczrny4f3cchJWxQ
	 xe/Hdv1PWXlz1YzJDhXCWrbzdhqO+n+K1xuPoo2pbmaCZSO5tYsm1qUburFH3XG0/SFNA
	 WdqOEHwLHyMAwkEnwq7lyF/GEnhHR6/nbte7dw3/8KiJJsu3L0IMBKiJrtirlHAUxlUNd
	 5/kicb4z0sYsh0QqFq3TkwwmmrR93OawRZ0lLCaqJmHygaLeiE8tpwnq7R5RqUUcfSUUt
	 3E8gouOGkYonNzaL4Hxey3BHKjcTuRCXYJd5i2OgkH3c2/MDxusE4ixS/wOVQMtH9ZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796306172;
	bh=Lp/kLILFmrdUMS4oG2/Sg1gIlQlT4J41f9mM3f2Usx0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=djGpVGFiy4Z4Q/FljMsphBQCBY93+uP+hj7w6MU39Y0zlqoIl9OpdfLydljDSCAg+
	 KtpicejZ0puZw5i3iajWBNg8ytsAH76Rqd3Cf+2tOy32S5sTWeJaVKbY41g9nAqYJ9
	 FJvx6P1nI+UncbBmltWnE7U6/R/i9a/dAqXcX+055zSeLshjk7qK2ea7x/g64tROA5
	 S2D9wS5Dwi0OUtpCJELn3q0CkILOBsrnyK/E8AEuV6sc5ivR6XMVAUpaoi3G3YHdtv
	 PMYdtGCxES2fZf0Y3GlT7c87KvR9TUNjnTqHI72T/wimVWQSOMEMKGXUEl/tN3xure
	 at4q/Ys4STVQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BE98D61AFD;
	Thu,  3 Dec 2026 13:56:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A76D0109
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:56:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8D94140A72
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:56:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YD4bc_hzFHpX for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 13:56:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D7B5540A5C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::36; helo=mail-oa1-x36.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=Ouxm599m
Received: from mail-oa1-x36.google.com (mail-oa1-x36.google.com
 [IPv6:2001:4860:4864:20::36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D7B5540A5C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 13:56:09 +0000 (UTC)
Received: by mail-oa1-x36.google.com with SMTP id
 586e51a60fabf-4ada9579947so8692146fac.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 05:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796306168; x=1796910968;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Lp/kLILFmrdUMS4oG2/Sg1gIlQlT4J41f9mM3f2Usx0=;
 b=Ouxm599mkvwYAZfRhGjrgx5VbpaLtFpFVGw3mt7NxjVB+yDdbwyhCrFBZKA0+eNpo+
 BiNbqgUYKYGgBB//dGroXQfLqXZv8L5zELGfBLWou4nEfgCwDkMVmwZqY6US/uoGVpq/
 uZrjtkTshCPdYG/b1R/DvxPtak7F4ioSXtHbkrxQd82BXF5Wu62aNJOAIi73hp7UUnf0
 l0XRzrv3oZQ3dbwt2Jp4VKCotUXdoHY7IBQZ7FuMBZx7IGn14XhK7uj0BPoE2eTjGvqY
 sfIl4EW5EunET9mOFOJN33+ZnwYgWikhM8uE6C5a+Mat0bqflUoTxYatZbY1ReWKrrVP
 0e9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796306168; x=1796910968;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lp/kLILFmrdUMS4oG2/Sg1gIlQlT4J41f9mM3f2Usx0=;
 b=VeWpD4TmGef3vfm7Co9LpxbL9/MJw7JQg0jsVWGSc/7Kz+seD6afsXP9MmBs3txSCA
 BsEX1BihdFVVAiz+ewjVA6YCdf/RzZEEV7ei1LVv/bMOknvTY4allPAusibZZtxdl5SQ
 MT/QuvWQt8Yd4PbWT8kxTxE+GZeGC82+81CCrXvWT9GNMtqXGQjy0Oh5qHjXOxeeTzJy
 0R+RGOHFyXF5VglUtuVYu4eRC3HXar8L7lFGZsMqRSxNqbxvhYjyijPtKDooZdf6Uvyh
 G3PvtcxrVzCxM7IfRau7jlGCHTrnw8GJSkAfHnDyNVrqhqCetiOKF1sgAPAWM3Ienf4h
 XWhA==
X-Gm-Message-State: APuU4Z8ooHZqjFRmVzDcFPmfLGMU+IhC2tkAPwitywMsrp+VooGyZJhw
 pBwWIT+t/0WbhfekcIea5rngJmlkcEN8hiLF+XIfo9cYLI4g6/Vztm6mFTWillFpMIM=
X-Gm-Gg: AZFdTZdHG1a50zP/PgmUw2D6Au7bTD/jnvXiudEfe2dzwWH/TG6/4ckcdp2JYJ4EzEz
 YKBN5xeMoDjnhvGR/ha75sp/8dcVjALyE1GB/zSjVaB1ce/5xwEVrSPyYbzjO6NsscgdTBan9Eu
 sDf9y/aEMgKH12Nc2gDVuGdn01/7n/wSzmKsNa0A01LZ3m6Ys/Nc+lEpit3sPj4HDaVNWoi49M/
 /mAY2Tu2t6YajK61h3U7VoymqMAkZsv7gsKi8TpFwxmN1VufJQ3vJinoh9bgUAR9fg+lYplNpnJ
 MObX3klf8Ymq2MVi2SVM9rpGkWsDdCBbEtQ3pVngD6YjGGBOhmArtahPefQEdDzp6XCBAj+y7dl
 5qjAjVcpkGT4cYDN/fMSOm6xsyR+Hy7pGvMXuYvU58hRLkG/tyL7PSeKgdC/f0hmGao3HDjOPgw
 M1QaQx9NxFgyTLOcd2aLs9vVOVh2KWrHcgwA4+GfTy8IG47HoHjhLwnmiPnJtVgwkSGmpjxqJVt
 4o+EBVyYddRqInao8LH5fDvMEFs6ObShgyh46LzcowMCGDMwqDTaQLh1AChjs36k5BX29zkbDC9
 ATgY2i7g49Grb8soaRH8AuNNiXPjVd4/PjWWEZvHjv6S6SEbH9CoXa24b8mIee2JvfA+iNeqG6Z
 kyA==
X-Received: by 2002:a05:6820:83cb:20b0:719:1ad8:a352 with SMTP id
 006d021491bc7-71b394030b2mr26817001eaf.27.1796306168410; 
 Thu, 03 Dec 2026 05:56:08 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7?
 ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm31006738eaf.3.2026.12.03.05.56.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 05:56:07 -0800 (PST)
Message-ID: <d73ca703-4604-42a1-b9c4-b820b27ab318@baylibre.com>
Date: Thu, 3 Dec 2026 07:56:06 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>,
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io,
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>,
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>
References: <20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com>
 <179625002633.3586051.4169591219116489201.b4-reply@b4>
 <b1756f55-9608-4e4b-863b-2042b67b9d56@oss.qualcomm.com>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <b1756f55-9608-4e4b-863b-2042b67b9d56@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:06 PM, Balaji Selvanathan wrote:
> Hi David,
> 
> On 12/3/2026 3:50 AM, David Lechner wrote:
>> On 2026-10-19 16:18 +0530, Balaji Selvanathan wrote:
>>> On Lemans EVK, XBL hands over to U-Boot SPL, which loads the
>>> TFA-OPTEE-U-Boot FIT image from a UFS partition. SPL_UFS
>>> currently only works on the RK3576 boards, which load U-Boot from a
>>> fixed sector.
>>>
>>> This series builds the UFS/SCSI core in SPL whenever SPL_UFS is set,
>>> adds the Qualcomm UFS host controller and QMP PHY drivers for SPL, and
>>> lets the SPL UFS loader find U-Boot by partition name or number.
>>>
>> Hi Balaji,
>>
>> Do you plan to resume work on this series soon? We would like to make use of
>> the generic SPL UFS patches, and we can't get our work upstream without them.
>>
>> Just trying to figure out how to proceed so that we aren't blocked indefinitely.
>> If you are not able to, perhaps we could make the requested changes and submit
>> them for you (keeping you as author, of course)?
> 
> Was working on the review comments. Will complete them, verify and post v5 by 6th Dec 2026. Hope that is fine.

OK great. Take your time and don't feel pressured to rush. We can wait. :-)

> 
> Regards,
> 
> Balaji
> 
>>

