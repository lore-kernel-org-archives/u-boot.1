Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA18606A32C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=v5Z93Rvv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoqfFOhP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A07B04067D;
	Mon, 30 Nov 2026 16:17:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SFL5m1Fnw8Ia; Mon, 30 Nov 2026 16:17:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 49D10406A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055420;
	b=UcED2pNwlY4vlTyJ4Y5q9lD2Dnzx0SxpALqKFXSG5LVUtetUnXI3joo3TQBfJ4g3tlAO
	 M6XKd/CssInXWiX8tKOiNzKeSHDI/0cttEvuE3zB//qsRpUN6LlMiPgqRq+BqCYWdtksa
	 x4ooPur1z0kf5e6Ml9XadD6u2hdsn6QokEjSZAVlYClp93PjgtvqMDJFVkxzEe5gdnbtE
	 0mkXSUf2tf4kh6zcMlAxegInbGaH+yhsB31ToOxK+7wZ+SXcw6L0kcaZwnMcy05TJxC7M
	 44c/UWPEpXBxAtJgRwgyXFlkYi9R0MhGGJjxpNY5Y0zwRCGeOjeOpqSkMVKA9YuXTIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055420;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=2fBtVSyTdi5xYanNQ+pb6YaIYosAcAPZugImgQTBEgY=;
	b=SxU/x5DJIgyxAH5Q/Jocq6IzcayA5u8RbBbQe5n9Rb2+xxjFYWcquz9dCjiL+gMK71z4
	 sp1hq0tOcc7W3BrmAUyN3/aBQfxIyG/IsGp993HICNlctRSyicKtK+1AunWpiPrKia0Dy
	 Wr5crdT07yUSbHIl9lExIrB19Il90tC43eQjzOSpOqnstYgpXPE9jY40wH++sq2Mw/+T+
	 7FmQHOojY77Esd5fFBrZJN5VCtsVts5nH3aLWUZiuOObwJDNgu+rQdr6RD3/GnN/b/B+6
	 OMG+NDAbbNyETUUF97xNUGrLNMiMO2+s6xC5NACBlY2pSdlNv91DewVXLEun1WIqhTw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796055420;
	bh=2fBtVSyTdi5xYanNQ+pb6YaIYosAcAPZugImgQTBEgY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=v5Z93RvvcgfaPrNkuViGrhxQ5Vb8/DyIdCEqxPvaO7t9ZigzozFF1ZHWv3vAq0vLH
	 PcdGbmo7B8wXFyAepreouFEzyJm3oYmsG0T+bh8x4Nxk4vCCjqlMuYq90swr5VpsML
	 A3Ntlu09vx9T9GWN9tGLoFGZ4TPUQ6j/n24b7LDvsnxhEjrA0LqizZNtx/m0/qck6z
	 IhNRUMHUOnVWCSfrvnFWaDuWvPHeF+ReO9MoOHwnf0zpp5uT9XhhbBo3aEtVZ9NC5L
	 xMDQd5J9htuPfZJEIlOJuRhdButncVI7UYg7XbK26B1Id3Lcx002qz8mXDfuT2NdDS
	 +/B3lYi92QMgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49D10406A1;
	Mon, 30 Nov 2026 16:17:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 861D7D1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:16:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6BDF540281
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:16:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZMh0d8y-y4M for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:16:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7547A401FE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62d; helo=mail-pl1-x62d.google.com;
 envelope-from=nathbappai@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=uoqfFOhP
Received: from mail-pl1-x62d.google.com (mail-pl1-x62d.google.com
 [IPv6:2607:f8b0:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7547A401FE
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:16:54 +0000 (UTC)
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f0481b35c9so61591965ad.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796055413; x=1796660213;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2fBtVSyTdi5xYanNQ+pb6YaIYosAcAPZugImgQTBEgY=;
 b=uoqfFOhP6IrQI4bq9ydf/wSewxQUkdrcPNzyqYAE6cgcuOa2Y5pXG4WmfcqsdCadQ0
 Jb06Sbhdcup3tA7paX7srqN82FUvgPHOVU8snESnDS8pFXdxXnv32BTpe4s8elEBK0Fh
 ZUmQik13W94MTTCdcVUYc+3JP6P7In86Y21ealWbXbmZMCLpY7nbxG59wqjciZSVvfj5
 z9oDVZxs8GKT1UHFttRp5HooQWp/OStDpRFqr5pGj6oddc5Y0iKeytUc3YItGHEN1KEv
 QLEizkuYvRkDupKEzkHiH/jeQG7gIk8omdu/OE3Eya1gT++HQwmHshN4QD7zawooazEK
 OLxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796055413; x=1796660213;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2fBtVSyTdi5xYanNQ+pb6YaIYosAcAPZugImgQTBEgY=;
 b=m4RYJG2sV8hdQPdUcTDEdTkMEC+MBCBmXAwE6y/99nGjjfJlri6HcxMDTStlrtFRXJ
 UDtyYzP6XxcX+BFxFEYQFCVk0RsKb0aF1aHZBmVfnXIM3B33jMEi+30NclnpuHvogbvU
 /1h+mzcwA5ZvhuDk0o/gWd/Y8p997GAjXBTSK131lY096HeLuxutycjj8lDd6UFVn3j/
 yPKuoLBYtp+T464LTtNY5T9AtXpF+imS1LGxTpl7NXua4YF3V7cM1T7iBJxe0h+349wz
 8jx27ftql26bOXX8FHT3V3PVxbW+OCQjiPKq5qqWMAsT6ofxxJv7VOrUFm38hoP/Hw9L
 3vPA==
X-Gm-Message-State: APuU4Z+07liPi/+AT2ZxsEzlbXSZSSaAjogWJuxCmcHxqTqeATIWXYrO
 iaIJ1ZI46F5SRmw91UEmeVUJC7SpVRNQzggUZvbuEhlvE0pVo/u6LJoi8Hd161/Aj/C44Tvmfpw
 WbDm/hYd+OpGDBnIDQ+Tlg9Pb6hlv/hY=
X-Gm-Gg: AZFdTZfQbg67CaootwnBsc10cbVozNSfBJ4T136fnRurewHny4yreUzCdonFkkodCq5
 ReFMqAur6qyAWkGBDEdzDdVy1thvRkVppN8+Bj5VijEVZ3KK5pYdIFZFpgWL58cvBpJwsaHkaWx
 FHexfu0+uH8di+d/xqU7LRqPsjqiJrwh2T0QRjV5hBTAnOUkEKCjRu/ez9u04EYCTJ7bm6qO2LI
 1KyL7jb2lWIxhSpbuCtTWUY+MTu3Rh4XCYb97/BnSjha0hUgooVs2BM9A4XR2K/1CwEInv/efYc
 oujUklLqoIz+G8Ce46L5ykM620dw20C+KW/GmuKxq/1XK4DHQ8+aOGatjDi6hUvhJ3KQ1zoXzHB
 qxBqRHu12C2aI5i99giTgtH3wiDk4AVpECCMMtd9ZPIyOz7Kk4MpDPs7Yl9c=
X-Received: by 2002:a17:903:41c2:b0:2e9:3dd0:c7d with SMTP id
 d9443c01a7336-2f03f1d86f4mr325515725ad.20.1796055413113; Mon, 30 Nov 2026
 08:16:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CALK-3m+C2d93zkDZmv6cMKKRmtusmFv5rS_E4x-=RJB1u7XrXg@mail.gmail.com>
 <CAC_iWjJov1Xtntiazygt6OcQ3nnzamDgMpKG4b70=7UmKKZgWQ@mail.gmail.com>
In-Reply-To: <CAC_iWjJov1Xtntiazygt6OcQ3nnzamDgMpKG4b70=7UmKKZgWQ@mail.gmail.com>
From: Biswapriyo Nath <nathbappai@gmail.com>
Date: Mon, 30 Nov 2026 21:46:16 +0530
X-Gm-Features: Aa3M54pelSbsyZBF3NxssCgfVrMUYNT88DTQ_laPhufc1DWuAfFqO_gi7FAyuDE
Message-ID: <CALK-3mJzyvT1Mk0Wc2wCfQ4-74Byipssoo73609BKEvP0m7B1w@mail.gmail.com>
Subject: Re: EFI runtime services fail in Qualcomm SM6125 SoC
To: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, u-boot-qcom@groups.io, 
 sumit.garg@kernel.org, xypron.glpk@gmx.de, trini@konsulko.com, 
 casey.connolly@linaro.org, neil.armstrong@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 9:34=E2=80=AFPM Ilias Apalodimas
<ilias.apalodimas@linaro.org> wrote:
>
> Hi Biswapriyo,
>
> Can you include the output of the kernel boot with efi=3Ddebug as well?
> It will print a map of the services that ended up on the kernel.

Here is the memory map with efi=3Ddebug.

[    0.000000] efi: Getting UEFI parameters from /chosen in DT:
[    0.000000] efi:   System Table         : 0x000000013fda5000
[    0.000000] efi:   MemMap Address       : 0x000000013e442068
[    0.000000] efi:   MemMap Size          : 0x00000000000008e8
[    0.000000] efi:   MemMap Desc. Size    : 0x0000000000000028
[    0.000000] efi:   MemMap Desc. Version : 0x0000000000000001
[    0.000000] efi: EFI v2.11 by Das U-Boot
[    0.000000] efi: ESRT=3D0x13e49a040 RTPROP=3D0x13e49c040 SMBIOS
3.0=3D0x13f5cf000 RNG=3D0x13e443040 INITRD=3D0x13e444040
MEMRESERVE=3D0x13e450040
[    0.000000] random: crng init done
[    0.000000] efi: Processing EFI memory map:
[    0.000000] efi:   0x000040000000-0x0000456fffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000045700000-0x000045cfffff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000045d00000-0x000045dfffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000045e00000-0x000045f3ffff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000045f40000-0x000045ffefff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000045fff000-0x000057516fff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000057517000-0x00005bffffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00005c000000-0x00005c9a3fff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00005c9a4000-0x00005cefffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00005cf00000-0x00005cffffff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00005d000000-0x00005e3fffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00005e400000-0x0000615fffff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000061600000-0x0000619fffff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000061a00000-0x00007dcfffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000080000000-0x0000b28affff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x0000b28b0000-0x0000b45dffff [Loader Code |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x0000b45e0000-0x0000f2ffffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x0000f3000000-0x0000f3bfffff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x0000f3c00000-0x0000f4100fff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x0000f4101000-0x0000f4300fff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x0000f4301000-0x00011f8dffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00011f8e0000-0x0001204fffff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000120500000-0x000120505fff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000120506000-0x00012111bfff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00012111c000-0x000121c8dfff [Loader Code |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000121c8e000-0x0001225fffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000122600000-0x0001227fffff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000122800000-0x000122800fff [Runtime Data|RUN|
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000122801000-0x0001229fffff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x000122a00000-0x00013e3fffff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e400000-0x00013e441fff [Conventional|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e442000-0x00013e443fff [ACPI Reclaim|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e444000-0x00013e444fff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e445000-0x00013e445fff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e446000-0x00013e446fff [ACPI Reclaim|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e447000-0x00013e448fff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e449000-0x00013e449fff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e44a000-0x00013e44bfff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e44c000-0x00013e44ffff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e450000-0x00013e450fff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e451000-0x00013e451fff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e452000-0x00013e45bfff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e45c000-0x00013e45cfff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e45d000-0x00013e45dfff [Loader Data |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e45e000-0x00013e461fff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e462000-0x00013e486fff [Loader Code |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e487000-0x00013e489fff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e48a000-0x00013e496fff [ACPI Reclaim|   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e497000-0x00013e49bfff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e49c000-0x00013e49cfff [Runtime Data|RUN|
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e49d000-0x00013e49ffff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e4a0000-0x00013e4c1fff [Runtime Data|RUN|
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e4c2000-0x00013e57afff [Boot Data   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013e57b000-0x00013f5cefff [Boot Code   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013f5cf000-0x00013f5cffff [Runtime Data|RUN|
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013f5d0000-0x00013fbfffff [Boot Code   |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] efi:   0x00013fc00000-0x00013fffffff [Reserved    |   |
 |  |  |  |  |  |  |  |  |   |WB|  |  |  ]
[    0.000000] esrt: Reserving ESRT space from 0x000000013e49a040 to
0x000000013e49a078.
