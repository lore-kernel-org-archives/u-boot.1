Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522DD606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 02:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UGOqZZVf;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=flb99OX2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3032781228;
	Wed,  9 Dec 2026 02:18:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N_V_w8E2re0x; Wed,  9 Dec 2026 02:18:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C6B3B81110
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796782681;
	b=I46HwWgQpzE7y4T2pfAcQKIhjOrbzK9H155/ODBM77sTvPKPx/iimmomOHb2M6u3kKdV
	 7c82qWbtY64ib7LKi6x3h/nBvH1KxvvRJkswINoOYCAfW2mtGah2yZKtjD6ypKn+VFROs
	 mdD0OoPAYjiyEx1s20MPFphiXPT6s6LCqL4QtEsTv+XVynpAAP+yV2VFzff8tNF0WNlFi
	 asBiFVP0gv9Dv1t+ivMF6C4AV3FJrrM3FVldnpTjbA55PrymOMZPRwRjX89Sxy2U7Mdzr
	 ygowWiFpysBgw6o3ED3bnHIkp0RnSFYkwYk4l4HCBGeiZlCrZYZ//LXAS97TkaJ6Gkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796782681;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wId4k52KT5KlY03eJVwlDdQ+GB0PBE+JStcYbadg7us=;
	b=m+qKMJsc/hCD1gS42n7Zt49Ek6kI53LR0mW4GuCZXvVqlP0tL6U0zKvLCGSMfmv7j5LL
	 WXbVRcVb7yF6llZuKuCljnMN/s+sl3cIORUch0vnvWtUiFHgANgeER481G88BTVkvhtar
	 YcqoGG4/wtuJC8btmJVtpN0F0PI86iWDateVSw7gYoUtePAMJ+YXj3lWjtHcyXWYp0fWR
	 9Siihy3aDZGdivfsSi1ZEaI27yfmbqzUNFaOxf6vkBrl+101iKf7TOnznjWfrwwR0HnVa
	 kDxfHDhvRPGZ+N8GPEiOWRGW7yJrcdOZWKN0H213k8qxoKZ57oOLr0c+UlE4E9FIUig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796782681;
	bh=wId4k52KT5KlY03eJVwlDdQ+GB0PBE+JStcYbadg7us=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UGOqZZVfF+I2XdVIExNZ9B3rqXMAWzhq1/8AvptLw/K0GxThhSGQ59Jx0/cK8fNVT
	 aDAJd6o+y6hxBBI3sT4X9l9Hme18e1kwzkeAThK17zKi6w5TrHMltCg9x2YaeAeJxW
	 PZmkI6S3ZMmj8iFcTCzdu/9AfGa1T0HuQnx9DvuyjvzkLy0z8zNmsXNl4ncAFTFj1K
	 jUic4ckx209i5LTy+7hf6/TDCvpQ2lO8FlZtWNo8P4BMUraPB0I0FXETCHMf+9mT22
	 DDw2ixR2PMymwLv46aep9DpNyZRahCgUouJhMZaqHQE1qPpZgrbDNQWKWvv2ZVtjUt
	 wS0Oq2ZX14pTQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C6B3B81110;
	Wed,  9 Dec 2026 02:18:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2EE1A1BF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 19:32:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2123460A81
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 19:32:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EMXw082Ils5h for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 19:32:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED3036088B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::932"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::932; helo=mail-ua1-x932.google.com;
 envelope-from=tgamblin@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=flb99OX2
Received: from mail-ua1-x932.google.com (mail-ua1-x932.google.com
 [IPv6:2607:f8b0:4864:20::932])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ED3036088B
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 19:32:32 +0000 (UTC)
Received: by mail-ua1-x932.google.com with SMTP id
 a1e0cc1a2514c-990fbae94f5so50465241.3
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 11:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796758351; x=1797363151;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:references:from:to:cc:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wId4k52KT5KlY03eJVwlDdQ+GB0PBE+JStcYbadg7us=;
 b=flb99OX24Z3DVh1vZZ5/Qqcc3fw37cxbpaX5aksou85JOZ4GsABJQ40eXp3FV9TGKf
 GzHHaOwK0Sb227/9r/7xdiJyqooUNQLShYuHuq7wby8xU/3Io0JGsG2/pSngqvoGALC3
 5MSj5x2l0kCjJwXwhypl+ayCLuD3MTG9Iar9f9DQwoelIxXNOd6XMW8Ds+tNymUeVJ8M
 wNPO8y2pLTJX3TGaE+TnZDpzoUZFh9/qW4ksDwwmd0PXcxLyMPmGKVikXoaNNEAiPZT/
 jdwedvg24LJc9Z40BLfyy292E9ZljwDLY2CXXFRNShjgi9lw0sUbFfPcxouMAdyc7OJP
 USUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758351; x=1797363151;
 h=in-reply-to:references:from:to:cc:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wId4k52KT5KlY03eJVwlDdQ+GB0PBE+JStcYbadg7us=;
 b=jQpDnD26yH2nnEEDyos167iPlBL+WZQOp+mCdnFRtRSdJqfWdG+xWUo+gvlJryGghF
 yucVu22E/bklKGsqrlMINNc5A9uALcycK5xlck3oI4Mzxg6Wj77qWy9ecBX4khQmMAIl
 Wi5uZrNVInmtQ8q1NtOqXdpXkPCJeBV5KGQGvynYMSTP4QlInz5rB+65PygvUhPEGw0a
 hGOuLDfzv6wm4NnejO8rPDEuXxPmWPe6U1TeSVQ4kkxGDqHwnw4yHIaLncOE0plhTAa8
 HN0pz00Zc5RgWMLDwyFOxqGwoHWb9kLVVmaoiWEJliulot3IhRvna20Ie3CfMD2dQivn
 EWrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFvyFBoyiW6YqQTbMmn/syjIaxspJw/gM93RUUvD4DIz84Hd7ST5krFO8LvcepVkTvjsl2fGpY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF+cyxIwuVI7+YzbK/DE0u+deujQ8MRvEXRCRDLwPGqXwEFZO6q
 G1d8t8CXGDDeMspfH6tbIU006ZPuWMQMXloVxwAf4xcC+U8bR8xrHG4tVAc3W2gehgQ=
X-Gm-Gg: AZFdTZfJ/Q1CYbd95V2/abh8vV8Z7kEQbYtGMl63yVFNSJNBOO16AXRci02DLZujJLk
 6XrynsZ7DHkwKGpNwqJDnnVs8jf3aIQS1usJP0Ks4PcTxRzLtxuZZ/bzep9V1oemo5REHN02gNc
 +dKPZyXbYepFvYx3PUVEef80TziL9h/TLVcqUITxeT/Lv649Id8FL0XJS0VYcx3lv9N8Ll2PbMr
 Dk88ilBnTOwx3U8f64QOqPDMCsams1y+kQ4DEdeBTu0TWMGvEyHY2GPscMud866Iu6uOGvJsoOJ
 1JYhYYb2g2/I6tpfUF2g8yqAnPN2X23nddtGEDQlevPYwtTyfDZUPQN3T9/3ptD+dhYj/VW5X1h
 8MfJb2vh9YV6M0KUs3ygZMASze7eJv2yKCjSsqiOcRcOttIfhaNcGsxZtoPToFN9/py1hjQI/F4
 m7GW3wSVLstB3G9CHfFm5UyI0QDuwedR48PNyDbrxCoSrtrz4Q+iwzUoXcX0utpdfUXih7+LHVu
 F+arvF8FU1fTuAl+vV2DeslolEeFXlWlwcZfEpiTvMGHig2HtLobAp9yAYprS6njpU9/aput255
 dtZ3HWc3uHT12gQ2byAuWJLJ332aP3PF9nNQ5+J6+MGpfRj26lP4qW5Bz4c2d0QP
X-Received: by 2002:a05:6122:8f8c:b0:5f0:4edf:9e9a with SMTP id
 71dfb90a1353d-5f0532f7808mr57515e0c.16.1796758351286; 
 Tue, 08 Dec 2026 11:32:31 -0800 (PST)
Received: from localhost ([2001:1970:3847:e000:1977:be2f:4a71:2892])
 by smtp.gmail.com with ESMTPSA id
 71dfb90a1353d-5f05302820bsm62684e0c.6.2026.12.08.11.32.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 11:32:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:32:28 -0500
Message-Id: <DNFLOEAP3EKH.3R95Y55BZ0CHG@baylibre.com>
Subject: Re: [PATCH 0/6] Add UFS support for the SpacemiT K3 Pico-ITX
Cc: "Lukasz Majewski" <lukma@nabladev.com>, "Yixun Lan" <dlan@kernel.org>,
 "Tom Rini" <trini@konsulko.com>, "E Shattow" <e@freeshell.de>, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Bhupesh Sharma"
 <bhupesh.linux@gmail.com>, "Neha Malcom Francis" <n-francis@ti.com>, "Jorge
 Ramirez-Ortiz" <jorge.ramirez@oss.qualcomm.com>, "Quentin Schulz"
 <quentin.schulz@cherry.de>, "Marek Vasut" <marex@nabladev.com>, "Michal
 Simek" <michal.simek@amd.com>, "Johan Jonker" <jbx6244@gmail.com>, "Tim
 Ouyang" <tim609@andestech.com>, "Leo Liang" <leo.liang@sifive.com>
To: "Julien Stephan" <jstephan@baylibre.com>,
 <u-boot@lists.u-boot-project.org>, "Yao Zi" <me@ziyao.cc>
From: "Trevor Gamblin" <tgamblin@baylibre.com>
X-Mailer: aerc 0.22.0
References: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
In-Reply-To: <20261207-k3-pico-itx-add-ufs-support-v1-0-d806b6d2db00@baylibre.com>
X-Mailman-Approved-At: Wed, 09 Dec 2026 02:17:34 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 11:18 AM EST, Julien Stephan wrote:
> This series adds support for the UFS host controller of the SpacemiT K3
> SoC and enables it on the Pico-ITX board.
>
> The driver is a port of the Linux driver from Yixun Lan, currently under
> review ("Add UFS Host driver support for SpacemiT K3", v10 [1]). As U-Boo=
t
> has no hook around the power mode change, which the K3 needs to tune its
> M-PHY, a pwr_change_notify() op is added to the UFS core.
> The UFS reference clock, missing from the K3 clock driver, is added too.
>
> The DT node is not in upstream k3.dtsi yet (the DT patch was split out
> of the Linux series [2]), so it is carried in a U-Boot specific dtsi
> until it lands in dts/upstream.
>
> Tested on a k3-pico-itx:
>
> =3D> version
> U-Boot 2027.01-rc3-gf3441d4034b7 (Dec 04 2026 - 16:22:57 +0100)
>
> riscv64-linux-gnu-gcc (GCC) 16.2.1 20260810
> GNU ld (GNU Binutils) 2.47
> =3D> fdt addr $fdtcontroladdr; fdt print / model compatible
> Working FDT set to 4fef1aa20
> model =3D "SpacemiT K3 Pico-ITX"
> =3D> ufs init
> ufshcd-spacemit ufshc@c0e00000: [RX, TX]: gear=3D[3, 3], lane[2, 2], pwr[=
FAST MODE, FAST MODE], rate =3D 2
> =3D> scsi scan
> scanning bus for devices...
>   Device 0: (0:0) Vendor: KINGSTON Prod.: TY7B-128 Rev: 0004
>             Type: Hard Disk
>             Capacity: 122136.0 MB =3D 119.2 GB (31266816 x 4096)
> =3D> scsi info
> Device 0: (0:0) Vendor: KINGSTON Prod.: TY7B-128 Rev: 0004
>             Type: Hard Disk
>             Capacity: 122136.0 MB =3D 119.2 GB (31266816 x 4096)
> =3D> part list scsi 0
>
> Partition Map for scsi device 0  --   Partition Type: EFI
>
> Part    Start LBA       End LBA         Name
>         Attributes
>         Type GUID
>         Partition GUID
>   1     0x00000c00      0x00010bff      "ESP"
>         attrs:  0x0000000000000000
>         type:   ebd0a0a2-b9e5-4433-87c0-68b6b72699c7
>         guid:   eb86c683-a623-4230-8dec-cdf6cb5cc122
>   2     0x00010c00      0x00020bff      "bootfs"
>         attrs:  0x0000000000000000
>         type:   ebd0a0a2-b9e5-4433-87c0-68b6b72699c7
>         guid:   e07dc43f-5c9e-4cbf-a708-56ba027d1012
>   3     0x00020c00      0x01dd17de      "rootfs"
>         attrs:  0x0000000000000000
>         type:   ebd0a0a2-b9e5-4433-87c0-68b6b72699c7
>         guid:   0c273b03-c108-489c-a9a7-9c2f358842d4
> =3D>

Hi,

Tested on my K3 Pico-ITX (also an 8GB model), using a custom branch on my f=
ork
of meta-riscv[1], with the patches applied to the U-Boot recipe there. Ran =
the
same commands as the example above, saw the same result.

For the series:

Tested-by: Trevor Gamblin <tgamblin@baylibre.com>

[1]: https://github.com/threexc/meta-riscv/commits/tgamblin/review/
>
> [1] https://patch.msgid.link/20261203-08-k3-ufs-support-v10-0-d7120b1be33=
0@kernel.org
> [2] https://patch.msgid.link/20261203-08-k3-ufs-add-dts-v6-1-8e0fe7290c6c=
@kernel.org
>
> Signed-off-by: Julien Stephan <jstephan@baylibre.com>
> ---
> Julien Stephan (6):
>       clk: spacemit: k3: add UFS reference clock
>       ufs: add a power mode change notify hook
>       ufs: unipro: add HS gear sync length PHY adapter attributes
>       ufs: add SpacemiT K3 UFS host controller driver
>       riscv: dts: spacemit: k3: add UFS host controller to Pico-ITX
>       configs: spacemit: k3: enable UFS support
>
>  arch/riscv/dts/k3-pico-itx-u-boot.dtsi |   6 +
>  arch/riscv/dts/spacemit-k3-ufshc.dtsi  |  34 +++
>  board/spacemit/k3/MAINTAINERS          |   1 +
>  configs/spacemit_k3_defconfig          |   4 +
>  drivers/clk/spacemit/clk-k3.c          |   3 +
>  drivers/ufs/Kconfig                    |  11 +
>  drivers/ufs/Makefile                   |   1 +
>  drivers/ufs/ufs-spacemit.c             | 438 +++++++++++++++++++++++++++=
++++++
>  drivers/ufs/ufs-spacemit.h             |  64 +++++
>  drivers/ufs/ufs-uclass.c               |  14 ++
>  drivers/ufs/ufs.h                      |  13 +
>  drivers/ufs/unipro.h                   |   3 +
>  12 files changed, 592 insertions(+)
> ---
> base-commit: b087acc3a35723739373fe074066cd17a95c123b
> change-id: 20261204-k3-pico-itx-add-ufs-support-0a14ceecf152
>
> Best regards,
> -- =20
> Julien Stephan <jstephan@baylibre.com>


