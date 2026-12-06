Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D68606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 23:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Fbj5qgfG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dZvqAoKQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 515B48102F;
	Sun,  6 Dec 2026 23:16:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QGSkGgCa4lgA; Sun,  6 Dec 2026 23:16:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2EEA380FF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796598963;
	b=V79la6eDt7IRmv/FXlNBR5o2KPIl2dYgRMTasvU7vkDu44EqNWqK22y9GypXp3vxpJrI
	 9A/DLFR2UwRkMzTHuOIs1rhxAGrYlClST/LPtpZ1R6qGrN3ztoDg91g+gzqwJkWVEeIfu
	 W3xH3KXKdiKNGAH16r6YyZdWPwnHzdNG+rmmyNUQSDXU0pHXWB2GQ7BouI8DUvkWT9gSv
	 Zz9badsn+74qzBDgBY4rZuZcn8IOLjS5B6W4W/2MVhZtH98M8mvOSYwyhe2zJm6mcywZ1
	 b86IHqLH2MkJs5vf1wy6Oi3TWIU2YLozmRRin3+7ZWxMltX0uyrI3PePcckisMjaZug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598963;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qXO4uQ+485XCCyV1po8Sg00wG/hfZDDihn2DaBeHKJA=;
	b=gde3kAlp3c9CjvUFr61H1UsIL40mQ1HcIRgTH6BXwUeb2gDuByBKbrBoMl5rrUEOVwVV
	 DbPjJglj/E1pgC5VVgCqyvOICciYR6QPF8oDSg8SjBHb/BBuKtKVNl/uiv7IlhorSe9wD
	 ksg8LpzyHB+5KhbnMzJ/AuFQsJc43j9CfwPA3ZyLS94W/CDPAA3KzjV4ImtSXC9FIIKJ9
	 ZmJ5GQ4n4/mwG8Mfg3UxIfgxXrIyXP4zrkNJn/69ATn5ak5938OFxuRx0AAP5ZxGmI9W9
	 YRgT3f5VDkYxQdJNlD7F9uwrAx5pK3RTRPkCIVRKzSPDI2zlcDt6pPnao62HUsQq8MQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dZvqAoKQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796598963;
	bh=qXO4uQ+485XCCyV1po8Sg00wG/hfZDDihn2DaBeHKJA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Fbj5qgfG7tyrklHeh/m1zfYJze0VAacmG0tMz8pXhu2Nl/2TukiYmSjTPfOi1uscI
	 5C8/Gizdoazyzdpj5H5rkkyrawoHXreuUAxnZO/b+MxB+9aQwGlMz225rm3karp7QS
	 J/tkcZ77qEpDfr1767xeu3uL8hPJw13UqCjVxwtHP3FTjRDcPE9s8uRnoxHDUJNqtU
	 tblApIBHowY/D1PAoZPlgvqu2WbzGZqT5cLQAxJQENiGO/asXodER/KRqr99yu4HxP
	 m/ELHy8bLAExolhqsbnvfxLNGcWZUgIaSEBxhPCqCL1ku6nSZwNfJKC+4yr/5HNQXu
	 8ADyIDCGLgpwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2EEA380FF3;
	Sun,  6 Dec 2026 23:16:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 58DAB76B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 23:16:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3F06980FF3
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 23:16:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7cNHrtKqoI-J for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 23:16:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4E81080E81
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=217.140.110.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.140.110.172;
 helo=foss.arm.com; envelope-from=andre.przywara@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256
 header.s=foss header.b=dZvqAoKQ
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4E81080E81
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 23:15:57 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DEC831477;
 Sun,  6 Dec 2026 15:15:53 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 01F3D3F86F;
 Sun,  6 Dec 2026 15:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796598956; bh=ugm4OgXIB9LeAz4RZAsRzOwYZqvpMTI36uO5rt/M+RE=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=dZvqAoKQ+NwGrehhnqiAb4a3IAzvn9fQQHwumwmnlxAVZ1j2FVUsjfpHcZPXxej4G
 3GI6rPa/mB2r+HDIkzQ7gvFuBvhnUVSV2abaDp8j0pKIQU0TsophZRqyNEdrhAdO1b
 PNS2/7J6r7XVQpS30IPq+12PLE8j5+ocY++cpyqw=
Date: Mon, 7 Dec 2026 00:15:34 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Michael Trimarchi <michael@amarulasolutions.com>,
 u-boot@lists.u-boot-project.org, Stefan Roese <sr@denx.de>, "NXP i.MX
 U-Boot Team" <uboot-imx@nxp.com>, Richard Genoud
 <richard.genoud@bootlin.com>, Dario Binacchi
 <dario.binacchi@amarulasolutions.com>, Tom Rini <trini@konsulko.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Ralph Siemsen
 <ralph.siemsen@linaro.org>, Eugen Hristev <ehristev@kernel.org>, Stefano
 Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, Michal
 Simek <michal.simek@amd.com>
Subject: Re: [PATCH 00/29] mtd: rawnand: fix sunxi NAND timings, transfers
 and ECC handling
Message-ID: <20261207001534.391afa74@ryzen.lan>
In-Reply-To: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 06 Dec 2026 05:42:57 -0700
James Hilliard <james.hilliard1@gmail.com> wrote:

Hi James,

> Re: [PATCH 00/29]

so is this v2, as hinted below, or not?
And you will understand that the number of people willing to review 29
patches is rather limited, especially as you are not selling it well ...

> On H6 and H616, using the A10 encoding for tADL or tWHR can select

Sure! ;-)
That reads like written by a bull at a gate!
And that's not the first cover letter I read from you that goes like
this. I feel like a broken record, but this is not what a cover letter
is about: You should say what this this series is about and *WHY* you
are sending this. Is something broken? Does this support a new Soc, a
new board, a new feature? Think about this as a literal cover letter:
you got two sentences to get the reviewer's / maintainer's attention.
Use them wisely. This should not start with a summary of the patches in
prose.

The second big problem with a lot of your series: there is no real
user in the tree. Where is your board, your devicetree, your defconfig?
This is all about your Whatsminer board, IIUC, but this does not exist
anywhere in mainline at the moment, as it seems.

So until you come up with convincing arguments why we should spoil the
U-Boot source tree with a lot of supposedly AI generated (?) code, this
is probably not going very far.

Also it would be helping if you could watch beyond your particular
board's need: there are some Allwinner boards with NAND flash, and
they are not really supported at the moment. So you would make
more friends if you also help fixing those boards.

Cheers,
Andre

> no delay when the NAND requires one. The first three patches select the
> delays and clock from the controller's timing data and account for when
> read data becomes valid. They replace the timing fix posted separately
> in July.
> 
> A failed NAND command can leave U-Boot returning data from an unfinished
> read. A successful ECC read can also return the wrong spare bytes if a
> later command replaces the controller's ECC status, or if an erased page
> contains a programmed bad-block marker.
> 
> The remaining patches carry the transfer and ECC fixes into the legacy
> U-Boot driver. They keep the byte count for completed pages when a later
> transfer fails, preserve the physical bad-block marker, and expose the
> same BCH-protected spare bytes through automatic OOB placement as Linux.
> Both drivers select the fixed A10 or programmable H616 layout from
> controller match data and use the same calculation for each ECC step.
> 
> Program and erase now return an error when the NAND never becomes ready.
> OOB-only reads report the maximum number of bitflips in any ECC step,
> so MTD applies the same threshold as for data reads. For multi-page
> reads, the OOB offset applies to the first page only.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Timing patches (previously posted separately):
> 
> Changes in v2:
> - Split the A10 table refactoring, tADL/tWHR encoding, and H616 fix as
>   in the merged Linux series. Keep the existing lookup helper.
> - Account for the longest encodable delays when choosing the clock, and
>   for tREA when sampling reads without EDO.
> - Link to v1: https://patch.msgid.link/20260714232001.491769-1-james.hilliard1@gmail.com
> 
> ---
> James Hilliard (28):
>       mtd: rawnand: sunxi: group the controller timing tables
>       mtd: rawnand: sunxi: describe tADL and tWHR delays
>       mtd: rawnand: sunxi: fix H6/H616 controller timings
>       mtd: rawnand: account OOB bytes after each completed page
>       mtd: rawnand: check legacy I/O errors before counting a page
>       mtd: nand: sunxi: report and recover from controller transfer errors
>       mtd: nand: sunxi: pack one byte per address cycle
>       mtd: nand: sunxi: program the user-data length for one PIO step
>       mtd: nand: sunxi: write every protected user-data word
>       mtd: nand: sunxi: position spare transfers at the physical column
>       mtd: nand: sunxi: preserve the ECC result before reading spare data
>       mtd: nand: sunxi: reject ECC layouts that overlap the bad-block marker
>       mtd: nand: sunxi: preserve the marker in ECC page reads
>       mtd: nand: sunxi: reserve the terminator in the free OOB layout
>       mtd: nand: sunxi: expose only protected bytes as free OOB
>       mtd: nand: sunxi: skip spare transfers on successful data-only reads
>       mtd: nand: sunxi: use the ECC page path for normal OOB access
>       mtd: nand: publish a device only after MTD registration succeeds
>       mtd: nand: sunxi: finish scanning chips before registering MTDs
>       mtd: nand: sunxi: select the protected OOB layout from match data
>       mtd: nand: sunxi: derive protected spare offsets from the page geometry
>       mtd: nand: sunxi: avoid redundant PIO ECC register accesses
>       mtd: nand: sunxi: share protected OOB register accesses
>       mtd: rawnand: propagate ready timeouts through legacy NAND I/O
>       mtd: rawnand: report maximum bitflips on OOB-only reads
>       mtd: rawnand: bypass the corrected page cache for raw reads
>       mtd: nand: sunxi: advertise subpage reads with the ECC callback
>       mtd: rawnand: apply the OOB read offset to the first page only
> 
> Richard Genoud (1):
>       mtd: rawnand: sunxi: validate and maximize ECC geometry
> 
>  drivers/mtd/nand/raw/atmel/nand-controller.c |    7 +-
>  drivers/mtd/nand/raw/davinci_nand.c          |    8 +-
>  drivers/mtd/nand/raw/denali.c                |    6 +-
>  drivers/mtd/nand/raw/lpc32xx_nand_mlc.c      |   38 +-
>  drivers/mtd/nand/raw/mxc_nand.c              |    8 +-
>  drivers/mtd/nand/raw/mxs_nand.c              |    7 +-
>  drivers/mtd/nand/raw/nand.c                  |   13 +-
>  drivers/mtd/nand/raw/nand_base.c             |  338 +++++----
>  drivers/mtd/nand/raw/nand_util.c             |   17 +-
>  drivers/mtd/nand/raw/sunxi_nand.c            | 1026 ++++++++++++++++++--------
>  drivers/mtd/nand/raw/sunxi_nand.h            |   22 +-
>  drivers/mtd/nand/raw/zynq_nand.c             |    8 +-
>  include/linux/mtd/rawnand.h                  |   10 +-
>  13 files changed, 969 insertions(+), 539 deletions(-)
> ---
> base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
> change-id: 20261205-submit-sunxi-nand-mainline-fixes-v1-3d17e339cc8a
> 
> Best regards,
> --  
> James Hilliard <james.hilliard1@gmail.com>
> 

