Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AC9606A321
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 23:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CZjy8YOQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKtzsE+F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E8BCB606BF;
	Sun,  6 Dec 2026 23:53:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ApxStfltPVmJ; Sun,  6 Dec 2026 23:53:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B7E93606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796601225;
	b=bmHRv4FtjIRMkMbDTQ0CDSPBtxRcA1zDgoKs1tgBRCGTHlUSViiltZOWTDUFK5ldxVas
	 4mjGKB9kUB1RmzQkQkwkBtNhnjCwLy571chix0Vm+ARQpRroqE8MAZvqnhMhEa9Q89P70
	 zrEoMFV930MMgyj2L9SN/h3zqsmqmSR7FmZ+rdfKPCpG2GXi1x9lAi+4RAFANQGJi4RUV
	 Lj3QRHIXsYdp18ZNYUUChVmFcjGEiYlT0WnWQQ/R21X1Z2PhHu66ZZ6OaV78s8Izlnjjp
	 6FPkq6PdFqdCJNjFc3F4UtzbqeXMwmUL6S50osPGSCxtgE0+Oqs48f1QPyllieVOL8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796601225;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ji9E4pY8RmCFdecBptsQtNpFcRGKFJHOmz16fvsNy3I=;
	b=rXFkF0OnVby6A4fPb7eBzDlMCRS/1WUEjOv3VhgkwaOPQOFaqY0mJyrq67ogZLsB1JQw
	 1Y4GuAGmHpO3e91F0cjEW/MICFJYtQFkPg5gkONUlhfSL/s4ULlp/204xhRDy6oybHbrO
	 6YPHpKadbt0jWu2U0chcKNNWzGJEh8CD7xk9xeCIW/byo+LmYgecT2NGQkW/mLEzqnrs0
	 2ZVwlM6QPkpqvMODAEsNr2V0OWTi0ELZ4zNPqrQwqIeNNy9Xnecghhw8YtZG3C3F19CIk
	 1UbNK96E5PF2RxLbIplSJuA0yQ6lxqQZUnQYKTKCmLm5Fky0gfscRUdCNQ+NRDz2mvg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZKtzsE+F;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796601225;
	bh=Ji9E4pY8RmCFdecBptsQtNpFcRGKFJHOmz16fvsNy3I=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CZjy8YOQNr15rtA4Tt/XW5DS1Vh3cwN/dnSIgJDwv0hPzQBlcpAhoC+9WQi9xix6M
	 NEmt3yTVVMXuD1b/rsnWMe7yqEO+lr/cVi0dPJyH2OlDcBn9rS/Exg0CoZ610r2kVm
	 y8Tyybk3KqOSJj82TuclvcW0XNhtMTSLpecWX+mo5mmpv3+9nJB9MGTq/V2Gfp9MBl
	 CsooPb5Wiux0TBppN/nRigLIRkqqyDsvV42y5J0kiFU0BFJIYd62U4HpQMe+WtUgPP
	 qLivLEFjOXfevSADuEuS+oCkjUWWbw8oqcVCXRoB45fBLXQcqyqOwNcDf8c+hbY4HJ
	 /5VvozzSthnmg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7E93606A2;
	Sun,  6 Dec 2026 23:53:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C588C325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 23:53:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B6E516067E
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 23:53:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YDFNq0g5EENL for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 23:53:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C50C60673
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e29; helo=mail-vs1-xe29.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ZKtzsE+F
Received: from mail-vs1-xe29.google.com (mail-vs1-xe29.google.com
 [IPv6:2607:f8b0:4864:20::e29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5C50C60673
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 23:53:41 +0000 (UTC)
Received: by mail-vs1-xe29.google.com with SMTP id
 ada2fe7eead31-7cc91ddf447so825274137.2
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 15:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796601221; x=1797206021;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ji9E4pY8RmCFdecBptsQtNpFcRGKFJHOmz16fvsNy3I=;
 b=ZKtzsE+FLrBHcNE/zoN7TgK1AK6ww/1zvoYW0RSV9P9RbzctfE0npZdq/eCxTpBFYI
 xtUBZDolnlaNsFl0/wou7qD7PoDvjNrRyibhBHWVxXTF2tdru2fJEOFgrmiEybgDLp8y
 I4PxHJ2w+ka7E5s9hblgfGc0V+8uLAGnK+lvkrZMVKzL6YWGXIeZoLylwy+GADpuzODL
 vYjdbM7rkh6FwxDUt4BhTEdjBFuxEc+WD9QLTMts6511XcLSb2/EIkfYo+Gw61DMnsNj
 Y6cP9PgeXroZ14GEX5YmICVh6sz03F3WjueL0ycse78bSA7vRwzkA7nux2pMVu9UURJn
 yGnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796601221; x=1797206021;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ji9E4pY8RmCFdecBptsQtNpFcRGKFJHOmz16fvsNy3I=;
 b=Hk+e6f/xFvJwtKz6QqXrxKidFwoPLyR/Hiq9pWrd+ySo1l5kymbk6iL4YkpGS7PiTm
 mA+pqo1aBCbqhjD7VTfC//rOwJpN1M+NyBPONyDLIMJiMkxMFqIku5MoqJWH2kInNJXH
 1B8XmajIietdml2xda//idenMNVc8/rTBT8lkweJVCOy+EzzyvGkZKHAvLQ/CvS1nUXf
 qNs39qVFfGNSHGboer1beWrXgvg6RMru+XhvRLUq8je4LzN718YV4defPEinylyrAyzJ
 xyIbrZnbfuPDnHZ0IgXt3IrHW+nLVjdKOKS66Ymcb4xmpqI1weOvnd9MpZ2oIVgVQeBP
 DlZg==
X-Forwarded-Encrypted: i=1;
 AL+hErFpf0sIuz5HHpWe4Ec9w6sTlM0Q6q7JbA8oRiQD//Zj6Pr8mxno9e70i5IRqdZfFiNXm15V2js=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEyHkhZ7TasQX1I3hlr3q9UgynpIfY4ILEeHOUUHUNh8Cjg5+r2
 WDU5xq5Cjz+DS6nS3DDpaOSxzYEU0rO/pzWpsyxU2acReSK8tCITqU0KFiekj3XtjRpnugMKGmi
 sgr5AIUzmBOsWZzHXmkbO71VzRK3x77w=
X-Gm-Gg: AZFdTZeO35f4/J2LaqdfypMrk0t25ubREAXFGl/K/YLWZMwPrEqvtKKydfymIPdolAt
 3s41lHjlKKKQw6f5/mv07nATvmMMg38bttvWrW4535EOKeAowbt5sjZLp5Crx7uqWKOcvGtdcFn
 iYuOg6aBTD4m4UMTHYEVM1tpOP5vWE3p14nwgITaSGdGhj/05tsCJKrIfG21oLky3adjl0oF/uZ
 RllCzkw6iYwOXtgy0aCJLx96gMznYhoMu9OGy9K4dbB8YOJG95HzZKtkkQ6Jea2ENhdZP2yEero
 iRtA1gECGEhs4QaTN8Rb0wYmfyQ8HoW4ckirO6Oor7Sl2dVtoj+DQ6aLOLUu+aG47UvFB/tFLhc
 RPWPYwYSNwKG7Ar9twTSx4mBSgvTT8i2f9JNLeFVX2lC4aD0Ddh3SVYN5gUJvvCPSKo4GyZuJtj
 T/tu+JnfTO0fFk7t95x/9fNBWZHdXQscxCPduKG1hELQ4N9vzwZPbjmljCGsJqE7ie9DffMLeQV
 TL11+4k10HPFYsEx703X3ouDPE3drA=
X-Received: by 2002:a67:e115:0:b0:7da:dbbb:2e37 with SMTP id
 ada2fe7eead31-7daec7badd1mr6227472137.16.1796601220630; Sun, 06 Dec 2026
 15:53:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-submit-sunxi-nand-mainline-fixes-v1-v1-0-0b50b0d379ec@gmail.com>
 <20261207001534.391afa74@ryzen.lan>
In-Reply-To: <20261207001534.391afa74@ryzen.lan>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 6 Dec 2026 16:53:29 -0700
X-Gm-Features: Aa3M54ql7_VIhhajlDrX-iYa2ZT3Q_OBo16TNH63Kky8YUhE3F74Lh_R06yI27o
Message-ID: <CADvTj4oBqmmf7iBrHujVXvcLQookROgars061HDv7hq+jvGcxQ@mail.gmail.com>
Subject: Re: [PATCH 00/29] mtd: rawnand: fix sunxi NAND timings, transfers and
 ECC handling
To: Andre Przywara <andre.przywara@arm.com>
Cc: Michael Trimarchi <michael@amarulasolutions.com>,
 u-boot@lists.u-boot-project.org, 
 Stefan Roese <sr@denx.de>, "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Tom Rini <trini@konsulko.com>, 
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Ralph Siemsen <ralph.siemsen@linaro.org>, 
 Eugen Hristev <ehristev@kernel.org>, Stefano Babic <sbabic@nabladev.com>, 
 Fabio Estevam <festevam@gmail.com>, Michal Simek <michal.simek@amd.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 4:15=E2=80=AFPM Andre Przywara <andre.przywara@arm.c=
om> wrote:
>
> On Sun, 06 Dec 2026 05:42:57 -0700
> James Hilliard <james.hilliard1@gmail.com> wrote:
>
> Hi James,
>
> > Re: [PATCH 00/29]
>
> so is this v2, as hinted below, or not?
> And you will understand that the number of people willing to review 29
> patches is rather limited, especially as you are not selling it well ...
>
> > On H6 and H616, using the A10 encoding for tADL or tWHR can select
>
> Sure! ;-)
> That reads like written by a bull at a gate!
> And that's not the first cover letter I read from you that goes like
> this. I feel like a broken record, but this is not what a cover letter
> is about: You should say what this this series is about and *WHY* you
> are sending this. Is something broken? Does this support a new Soc, a
> new board, a new feature? Think about this as a literal cover letter:
> you got two sentences to get the reviewer's / maintainer's attention.
> Use them wisely. This should not start with a summary of the patches in
> prose.

This is essentially just a collection of bug fixes and such ported
from already merged sunxi Linux side driver fixes, for example:
https://lore.kernel.org/all/179642002958.1379194.102509484660577348.b4-ty@b=
ootlin.com/

I tried to keep this series similar to the merged Linux side fixes
since those have already been reviewed/merged.

> The second big problem with a lot of your series: there is no real
> user in the tree. Where is your board, your devicetree, your defconfig?
> This is all about your Whatsminer board, IIUC, but this does not exist
> anywhere in mainline at the moment, as it seems.

There's quite a few out of tree patches needed to make that work so
I haven't yet tried upstreaming a devicetree/defconfig since it would
be quite broken at the moment.

> So until you come up with convincing arguments why we should spoil the
> U-Boot source tree with a lot of supposedly AI generated (?) code, this
> is probably not going very far.

These are basically just ports of the merged Linux equivalent fixes to
u-boot.

> Also it would be helping if you could watch beyond your particular
> board's need: there are some Allwinner boards with NAND flash, and
> they are not really supported at the moment. So you would make
> more friends if you also help fixing those boards.

Are you referring to other boards using the newer h6/h616 NFC or
the older NFC?

These changes fix issues for both the older and newer NFC's
so they should be helpful for pre-h6/h616 boards as well.

There are more issues needing fixes beyond these as well that
I haven't gotten around to fixing yet related to sunxi raw nand, so
this isn't really a complete collection of fixes, for the most part I've
tried to keep this limited to fixing the issues the merged Linux
patches fix so that the drivers/fixes are aligned with each other.

>
> Cheers,
> Andre
>
> > no delay when the NAND requires one. The first three patches select the
> > delays and clock from the controller's timing data and account for when
> > read data becomes valid. They replace the timing fix posted separately
> > in July.
> >
> > A failed NAND command can leave U-Boot returning data from an unfinishe=
d
> > read. A successful ECC read can also return the wrong spare bytes if a
> > later command replaces the controller's ECC status, or if an erased pag=
e
> > contains a programmed bad-block marker.
> >
> > The remaining patches carry the transfer and ECC fixes into the legacy
> > U-Boot driver. They keep the byte count for completed pages when a late=
r
> > transfer fails, preserve the physical bad-block marker, and expose the
> > same BCH-protected spare bytes through automatic OOB placement as Linux=
.
> > Both drivers select the fixed A10 or programmable H616 layout from
> > controller match data and use the same calculation for each ECC step.
> >
> > Program and erase now return an error when the NAND never becomes ready=
.
> > OOB-only reads report the maximum number of bitflips in any ECC step,
> > so MTD applies the same threshold as for data reads. For multi-page
> > reads, the OOB offset applies to the first page only.
> >
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> > Timing patches (previously posted separately):
> >
> > Changes in v2:
> > - Split the A10 table refactoring, tADL/tWHR encoding, and H616 fix as
> >   in the merged Linux series. Keep the existing lookup helper.
> > - Account for the longest encodable delays when choosing the clock, and
> >   for tREA when sampling reads without EDO.
> > - Link to v1: https://patch.msgid.link/20260714232001.491769-1-james.hi=
lliard1@gmail.com
> >
> > ---
> > James Hilliard (28):
> >       mtd: rawnand: sunxi: group the controller timing tables
> >       mtd: rawnand: sunxi: describe tADL and tWHR delays
> >       mtd: rawnand: sunxi: fix H6/H616 controller timings
> >       mtd: rawnand: account OOB bytes after each completed page
> >       mtd: rawnand: check legacy I/O errors before counting a page
> >       mtd: nand: sunxi: report and recover from controller transfer err=
ors
> >       mtd: nand: sunxi: pack one byte per address cycle
> >       mtd: nand: sunxi: program the user-data length for one PIO step
> >       mtd: nand: sunxi: write every protected user-data word
> >       mtd: nand: sunxi: position spare transfers at the physical column
> >       mtd: nand: sunxi: preserve the ECC result before reading spare da=
ta
> >       mtd: nand: sunxi: reject ECC layouts that overlap the bad-block m=
arker
> >       mtd: nand: sunxi: preserve the marker in ECC page reads
> >       mtd: nand: sunxi: reserve the terminator in the free OOB layout
> >       mtd: nand: sunxi: expose only protected bytes as free OOB
> >       mtd: nand: sunxi: skip spare transfers on successful data-only re=
ads
> >       mtd: nand: sunxi: use the ECC page path for normal OOB access
> >       mtd: nand: publish a device only after MTD registration succeeds
> >       mtd: nand: sunxi: finish scanning chips before registering MTDs
> >       mtd: nand: sunxi: select the protected OOB layout from match data
> >       mtd: nand: sunxi: derive protected spare offsets from the page ge=
ometry
> >       mtd: nand: sunxi: avoid redundant PIO ECC register accesses
> >       mtd: nand: sunxi: share protected OOB register accesses
> >       mtd: rawnand: propagate ready timeouts through legacy NAND I/O
> >       mtd: rawnand: report maximum bitflips on OOB-only reads
> >       mtd: rawnand: bypass the corrected page cache for raw reads
> >       mtd: nand: sunxi: advertise subpage reads with the ECC callback
> >       mtd: rawnand: apply the OOB read offset to the first page only
> >
> > Richard Genoud (1):
> >       mtd: rawnand: sunxi: validate and maximize ECC geometry
> >
> >  drivers/mtd/nand/raw/atmel/nand-controller.c |    7 +-
> >  drivers/mtd/nand/raw/davinci_nand.c          |    8 +-
> >  drivers/mtd/nand/raw/denali.c                |    6 +-
> >  drivers/mtd/nand/raw/lpc32xx_nand_mlc.c      |   38 +-
> >  drivers/mtd/nand/raw/mxc_nand.c              |    8 +-
> >  drivers/mtd/nand/raw/mxs_nand.c              |    7 +-
> >  drivers/mtd/nand/raw/nand.c                  |   13 +-
> >  drivers/mtd/nand/raw/nand_base.c             |  338 +++++----
> >  drivers/mtd/nand/raw/nand_util.c             |   17 +-
> >  drivers/mtd/nand/raw/sunxi_nand.c            | 1026 ++++++++++++++++++=
--------
> >  drivers/mtd/nand/raw/sunxi_nand.h            |   22 +-
> >  drivers/mtd/nand/raw/zynq_nand.c             |    8 +-
> >  include/linux/mtd/rawnand.h                  |   10 +-
> >  13 files changed, 969 insertions(+), 539 deletions(-)
> > ---
> > base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
> > change-id: 20261205-submit-sunxi-nand-mainline-fixes-v1-3d17e339cc8a
> >
> > Best regards,
> > --
> > James Hilliard <james.hilliard1@gmail.com>
> >
>
