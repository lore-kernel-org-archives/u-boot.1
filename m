Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D91D606A685
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 15:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DOOaTSMM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h2LQZHhD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1A88405B4;
	Mon, 14 Dec 2026 15:09:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t00aQjOGAZwn; Mon, 14 Dec 2026 15:09:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D684406F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797260998;
	b=guWnjDXrrvXVyGzQQ4uv79VmR5RRDJC/HYR6RvaC9sPaypECErLoEipwMROKuacUGP/p
	 fKPBCRCnyvrg8pzbr6LZo7kWtRiLLfVCW0c2hNcsBe7ZDsLb12j/EPiqrxawf5OeCHS3Y
	 l8yslBQRoUgZHHOgQ+vQqiz/wRlMwdoIfdbbEybSQsLVAHhDHXq7ITx6RL0c4TIqUDrpg
	 BtPRKo4gQrqaC6rIW8yk1f7eFvFndlfb2nSGZmePC98RPYwwn6I+1Eq/zA1AdTm9Hnvt5
	 FTYCmKgXhNHNJ/Q5v3imeUnwrljU95uS1SGPaZFcINXeWAFHnOwW2Gr/yy3saoNgVDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797260998;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:
	 X-Google-Original-Message-ID:Date:From:To:Cc:Subject:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ej6xqX4jzKuGcc24N10bAHL0X3gl+kHZCWVBQ8LBqqQ=;
	b=kzIuOge/y5+8Wqsjd8ibzgZoUyhL1CSYarTuMFwDY6F/174Ynnjyf0SfzlJUWjaLhqyC
	 JfQV3F/zJBO+kUzdzvCWphqg6PbeXDTTZFFXYtryYTZ+iUYmKdGmh9WAsTe/OHh96f6J4
	 ZOOCkJQeVi3tEZMCe2KKNI+7c21xdK91dSwDF0pI96BiZyoehN4n+6yDNFmvUW34x5aps
	 RjmEWc+MBrRrnQ1Y0kKUZpbOwi50h3pmka3h5vp3JYcPCFVW7c2zUsDluaSmUtECmrzpr
	 EzX//DcBB0WKMJ/ospvbsKolLfUQZgMmAoX2Om9FYOvF9Cg6sOAug9vMLm6tdnP5SEw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797260998;
	bh=Ej6xqX4jzKuGcc24N10bAHL0X3gl+kHZCWVBQ8LBqqQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DOOaTSMM/2/vfnvjiFBQgyukxtjoTeRuVE2YegGMGhU6YctKlijt/TIE3b7ysYsB2
	 +LJ9iyYiW/5MEtkfiB/2wyNMeEqsOnngO8F7L2dyylw69UB9J9zW7I2AqCS4rPXYDJ
	 I687p6yh6e89D5oX/V+ekiFN8QB063uhvm/bunZmHK4yZq++kynCMIpzCiTMD0hCs1
	 PIZY9RC3gpy4tjefNtAfYQ18RYzh2R1M3YLlVozlHkxPsZepUqtnVGN7oEIvNnUPz3
	 G/EgYR25V/59QRl4tUilF8G1sxDBZ3nb7NHkjLjR7+wQ/6n5zvuhJdeGTRz3wxeDz6
	 2dlBkB0rEFQhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D684406F2;
	Mon, 14 Dec 2026 15:09:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E9DD778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:09:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F0B3340103
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:09:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1OIImxOKPFT9 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 15:09:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E7399400E2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=ansuelsmth@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=h2LQZHhD
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E7399400E2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 15:09:54 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so13762735e9.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 07:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797260993; x=1797865793;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:subject:cc:to:from:date:message-id:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ej6xqX4jzKuGcc24N10bAHL0X3gl+kHZCWVBQ8LBqqQ=;
 b=h2LQZHhDqc0xhgeA16DDExSwV+aF77wocnMlu3FTjzAazoCV0PSCeLUvwYEP+/mp0z
 T3uKftE6eEV9EwrNgvg3cZiIOONcIJNNHq7EX8JALuYUlBBzPFC5+JePS2onOKyhv21A
 UvLWjE0nQ4MIw0eU+/rnTYzdizKzMMkbUTtArI+yBYBGn+N71Vusz+9mvw2c0AABpdzw
 1y+dXVZZ5UXEzCX8d1LryZ3Yxx70C57UqlnlciTPWK6VaCsDDKSbsifcPht0+EF4qlDi
 AuLEhra0NxtWIXtD6zQhAG1xt5A1IE7uuzvJScfYocFz68Muuu8ALFo0gTuVVUTnIc5N
 P1Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797260993; x=1797865793;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:subject:cc:to:from:date:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ej6xqX4jzKuGcc24N10bAHL0X3gl+kHZCWVBQ8LBqqQ=;
 b=rvatR5sqE2YYgz7JPhPTjc6+X603hlklH9mSxfEZxEnMqdlx8OzpJkHyuGGpCst+24
 19zwIqX0NfDd6D1NUUWDvYIjHqDWJE5OGpj7rr+EkEmVbzdE+OrKNJbTsHItg5K05FnR
 wEZGWTERE2mjDA2PZqFsh3mLtWBoTTJJS/oH+MviROcefrK+Gp1/A+G+zN1q6Dw4FBaA
 d8b0+zfqZws/avkN2OWcu5vzvP3NiLPNMw/93ubqJYTVqi0e910juRRG0kRavoCKYvgw
 ExafMMs8qlSzqs/rC9sLv+xfJ/j3ZHg8w691kS9YuWi5G+eAaRjnuLZ3MUyIP2C+jcV1
 ilpA==
X-Forwarded-Encrypted: i=1;
 AL+hErEPktm8RQUnfrCwY+3C+nbjSnxVDgc6lYCd9w4MgGcqG+gz/49Z57OR05Q17a7yf+pwQA0vjAM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+5xAFuV1vGbl5+4eAedQ5Wi7BuvHwkOddGPOU6crU/AkmDKBpV
 MQb195BxJgC+Nk18ttH2GqyAjnaOnt3hqqsm1HSV/sC0Q4vx9bNohX6Z
X-Gm-Gg: AZFdTZcKpn4oZDaWpbuHJeQ6VRhNJsG2ILgF75Uo4ItuB2tWwQtZekEBjvRCJ36tsdR
 8ZganaK3jRiip6Z/bGeC7AbBODE79MZc0yRmjRhKczOHomRYHbEs4IUAHbIhJ8O7kG4NVHkZc2z
 o985ziN1xlhA0E22EOsNgWULntv3GXrSctNkDyZN040oOb3J3ogy5VErRte0pptlys6CltZo6Fw
 PYd9aV2z2Y7at5Fb5vpNpjSuQP/RP/y0axcldjM1Y8YliKsCHClaIv0/O5hdVet3YUaCeAtSFjT
 aBn20TjGIM3xhwBHMJs/qWgFxXoHjWcu+OH0pAu13W6t1UQIKA4IHbe8fM39NJA3eTekFCIEeHp
 2fFZ23nuJWGpKB9VN571Jo/Bv46y533PcXBobS5BqG8Upe5yexydAJi5LTkxHRurrFxv8Kpx7Ay
 xaBx5R28mU46zhYp5Q/XD9uV+uwe6Yxbz6A7xPj+4sX3Ub4yJ6TtMYhmDQo/UugF021Ak7u3j0n
 vGHn87kdfjzrTV6dx0Z46VxI+2Sx1DdR6TFzsjscIeId9Yj2eQ4WjRvaLcDH0eZyes1Bobx06Rh
 cXK9zBCs6Wu/V5+kMOrTPBskdxSwcL5Wz06WwidyjrjFZcn7O1O/5Kk+gPjcpgMtitPzrp3GjLm
 uT5MFHUY4EXFMLiaJnReIGEAxEJh7pRAUsK96ow==
X-Received: by 2002:a05:600c:5397:b0:4bd:87f3:b2c0 with SMTP id
 5b1f17b1804b1-4bd87f3b4efmr28995715e9.2.1797260992170; 
 Mon, 14 Dec 2026 07:09:52 -0800 (PST)
Received: from Ansuel-XPS. (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28b118dasm199013465e9.2.2026.12.14.07.09.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:09:51 -0800 (PST)
Message-ID: <6b2006bf.177f7ff3.2bc680.a568@mx.google.com>
X-Google-Original-Message-ID: <ayAGuYDzeB1Lyujh@Ansuel-XPS.>
Date: Mon, 14 Dec 2026 16:09:45 +0100
From: Christian Marangi <ansuelsmth@gmail.com>
To: Tom Rini <trini@konsulko.com>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Heiko Schocher <hs@nabladev.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Michal Simek <michal.simek@amd.com>,
 Vincent Jardin <vjardin@free.fr>, Martin Schwan <m.schwan@phytec.de>,
 "Lucien.Jheng" <lucienzx159@gmail.com>,
 Daniel Golle <daniel@makrotopia.org>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 =?iso-8859-1?Q?Jo=E3o?= Loureiro <joaofl@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Anshul Dalal <anshuld@ti.com>, Johan Jonker <jbx6244@gmail.com>,
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>,
 Mateus Lima Alves <mateuslima.ti@gmail.com>,
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>,
 Yao Zi <me@ziyao.cc>, Peng Fan <peng.fan@nxp.com>,
 Neha Malcom Francis <n-francis@ti.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 James Hilliard <james.hilliard1@gmail.com>, u-boot@lists.u-boot-project.org
Subject: Re: [PATCH v12 0/9] misc: fs_loader: reorg and split to FS and FW
 loader + FIP loader
References: <20261117122715.7983-1-ansuelsmth@gmail.com>
 <20261214150749.GA4157654@bill-the-cat>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214150749.GA4157654@bill-the-cat>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:07:49AM -0600, Tom Rini wrote:
> On Tue, Nov 17, 2026 at 01:27:05PM +0100, Christian Marangi wrote:
> 
> > This series mainly rework the FS loader to permit reading firmware from
> > container that are not exactly a readable filesystem.
> > 
> > Also splitting out the generic firmware loader infra from the
> > filesystem-specific code will make adding new loader types easier.
> > 
> > One scenario is when a firmware is shipped in a FIP container as
> > a generic blob with an UUID.
> > 
> > FIP are mostly used on ARM in the context of ATF.
> > In such context U-Boot is loaded as BL33 and the PHY firmware
> > can't be stored in the FIT image for the kernel as U-Boot should
> > not depend on the presence of the kernel to correctly enable PHY
> > for Ethernet port.
> > 
> > To handle such case the PHY firmware is stored in FIP with a
> > predictable UUID.
> > 
> > One example is with Airoha 8811H firmware where the FIP can
> > have a blob with UUID "d39d2cf2-9bd0-3ca7-93e9-e71b4f9250b2".
> > (generated from command "uuidgen -n @dns --md5 --name en8811h.bin")
> > 
> > With these example DTS entry:
> > 
> > fw_loader0: fip-loader {
> > 	bootph-all;
> > 	compatible = "u-boot,fip-loader";
> > 	phandlepart = <&mmc0 0>;
> > 	partoffset = <0x100>;
> > };
> > 
> > mdio {
> >   en8811: ethernet-phy@f {
> >     reg = <0xf>;
> >     firmware-name = "d39d2cf2-9bd0-3ca7-93e9-e71b4f9250b2";
> >     firmware-loader = <&fw_loader0>;
> >   };
> > };
> > 
> > And PHY driver using the get_fw_loader_from_node() and the
> > common request_firmware_into_buf() it's possible to
> > load the PHY firmware transparently by just declaring
> > the required entry in the DTS.
> > 
> > get_fw_loader_from_node() is implemented to actual get the
> > loader from DT. This was something that was already in mind
> > from when the FS loader was implemented but then it was
> > never implemented in favor of a single loader per device.
> > 
> > The first patch is a minor fixup for something that probably
> > won't ever happen.
> > 
> > The second one is a good reworking of the FS and FW loader
> > moving the internal struct to a dedicated header. (this is
> > really to enforce what drivers should use and what
> > driver should not mess with)
> > 
> > Then there is the request_firmware_size() new OP to get only
> > the size of the firmware. Useful for case where the firmware
> > size is not always the same and change across different version.
> > (the patter might be get size -> alloc buffer -> get firmware).
> > 
> > Then the FIP loader as a basic parser of FIP. This only
> > read the FIP header, loop all the entry and search for a
> > matching UUID. If nothing is found then no firmware blob.
> > Very simple implementation.
> > 
> 
> Can you please rebase this on -next? There's been some changes such as
> commit 5bd0071f9f1272e665f1618a88b536f40dcfe24c
> Author: Tien Fong Chee <tien.fong.chee@altera.com>
> Date:   Fri Oct 16 12:40:33 2026 +0800
> 
>     misc: fs_loader: Add QSPI RAW offset loading support
>     
>     Add support for loading data from a QSPI RAW flash offset through the
>     generic firmware loader. Consumers include the DDR calibration backup
>     restore path, and optionally FPGA bitstream loading from QSPI.
>     
>     Signed-off-by: Tien Fong Chee <tien.fong.chee@altera.com>
>     Signed-off-by: Chen Huei Lok <chen.huei.lok@altera.com>
>     Reviewed-by: Tien Fong Chee <tien.fong.chee@altera.com>
> 
> that need to be incorporated, sorry.

Sure thing but I would love to have it integrated (if everything is good)
in a timely manner as I can see the thing is getting expanded and reworking
the rework might get problematic... 

-- 
	Ansuel
