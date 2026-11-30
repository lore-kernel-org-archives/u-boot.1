Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FD9606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=VDPtFkMH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQnY354t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D34360721;
	Mon, 30 Nov 2026 16:49:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iJpHjRzMFDVL; Mon, 30 Nov 2026 16:49:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3156F60760
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796057367;
	b=QLDJ9rlDSIPL0BaFHgeZOkzMqc2NBKRCsDBp2eplGvKO67r8/sbdD9cYWJ4nNbMqvnha
	 8yhHSeVoMKUyU/G7DUNeWTvat8cVe0BltprDIQB1Voku+Ckhxk1NBSKFvjBw7Icp/i9NV
	 AEOThwbWN6lemYU1C8WsLSaBtttqEN3i5/Yr/KkvNfoc9ihCqys+WNh+Y/gZsNIQdoz6F
	 JVm5jLadNvPBpc+AkfmEsfApb9QuH3ss7Ryn7460MB8KlvcU2Sn0EbV3kIpraNF2FewVz
	 ipm8LyOf8XkCMrYM43ZQo1/m2fhB17Prst9KFbpC+Tp5ig95ifJHCs6nzZAJxWoC+5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796057367;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+xJ62CAP38O1YscYBlLZLTcUXjgPFV0X50pqAjsBcPo=;
	b=YN5LPMUvMaJKVHGPJTSSUt7gt+z/VGtRDpwk33ZOTrLam5KeUK/RnC790WLxmh5CHZdc
	 3oJe/35cUzsnlohj/ROYm48kpHMVpTPTUDwooK2QSef/9NaHTzNORihWv0BC0voNIAL1c
	 znSBE9UpyJj26+VWHq/dhdpNWVWB5S8w/yh42td5oKN1tZ8/ZhiT+Na+MZ//NbEFG8fcC
	 nUkHFl7TRbrbUf8Csd+pXO17fjriNGZdTgq34NB3NzFOicS9oq9Y60m0Re0t/4GfyL3d3
	 yfcn2371rcYEeIhL8AphjFpDfCUyq+li/55DajLKpk1xVdCG+SWeIKBPgPWSFveY29g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TQnY354t;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796057367;
	bh=+xJ62CAP38O1YscYBlLZLTcUXjgPFV0X50pqAjsBcPo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VDPtFkMH+G2TNDVp8847MralNUyzXExEEmV0muxLJwI9Ez6RFqbzmVoJ6QM8K2KmW
	 LfVo3mqylgGOXEMw7efVgxYVp++poDmuS/QSV1UUaT3qhUzlg19joftIJZ8A60+JFM
	 uVlzr0ajn+sDjEzSfbyvGBtI80iqUrsdgeAhkm/vjVi65Wl0BfIp8AijNk+X3uNV6h
	 jtcsrMC9ogzcya3zxmhaUaD8hWhpsY0F8noC8OuNiff2FSWOBc8NDHocHY5Lo5MIl6
	 RQKKyrUT4SwUktNcjaoe80KIjn6cBLfXgO6qL4Xu8Zqc8A2QnmH03a7LxY+RaEfhUN
	 /R1dKCGmQ53uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3156F60760;
	Mon, 30 Nov 2026 16:49:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D7E13C0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:49:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3B1FC60760
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:49:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Rvkagzhebq3 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:49:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E0F1A60721
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=TQnY354t
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E0F1A60721
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:49:23 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-862b090e3c3so5662341a34.2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796057362; x=1796662162;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+xJ62CAP38O1YscYBlLZLTcUXjgPFV0X50pqAjsBcPo=;
 b=TQnY354ta6k6YRWEWfYBHZ4Di05hQ3xYWD36bn0sDXShYcAG+mOtoTamoTrDFVUv17
 b7JFil8izZ6ch6a9HSsjg9I2iRWvpUmQlKjURa6R3J7Ga+XgZDyJpNB/IvP/6Vcom6Vg
 +R2odaL1zlfOdQwMeKB7P+8X9L/0lZFasrIMYa+qOuicw9E18NwpSvHB/KGsAuFPdkLE
 1LVig/DEuo95b8cvdeuX5lASzi+G6DbyS5H8L2eLub75UVCO6VH0IP3ZzZ4h+EAHk5Zr
 Tpx904qLlbF8MeXxaDvQsmNTHyNFZkHImk8BYIbg0YI0HmVpMP9fNqdNEaOmtADNaGKU
 tpww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796057362; x=1796662162;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+xJ62CAP38O1YscYBlLZLTcUXjgPFV0X50pqAjsBcPo=;
 b=QEBQND7q5uHbvdp36AYeQXfJjXwEQhkPBX22wvUHp6gG3r+rPT/SKoTPHJP+SEzrjI
 H9IOqcEO4hdmmkCMaBeExEn1yWCjWdN/mPVlB2ZsEVBf08lcZSJH/ONfcBESDMut8jyu
 pQAg0NxbsBPPtj+GccoHa3Rsvx0Xggf67o/ZsQsqh667lEE0XXjaevAjRBhirZQe+Vw5
 OugOeE7dlru9XwlXM0h6hXlNXkI5RQ0NnQUItcBBaOrvZ8kTPjHQA+UmSq4KlAf2JcAO
 HiNL153D+6hC8tp2YRGQ3IyPUMhZI1NVTMYOblatOaV9GF0xP1AYc2b4E2b0r8HYVt7p
 wlVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGKSx8jr9fQ1WDZ+8HIXyPc25/SHQPW/DtgA/nJrK0jmY2sw8qLy37JwXMkzc9vjYzAzXO4qiU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9BIlgzgM8vLAYOYuiiUhZuTG5Nb6fA55Rq4Bh1pE5qdrJizMCb
 QGhU9Ic7lpRg5Eo3MZNScHkyS++nKPOK5ae4DfKfdTWZoBSccV5gLYsGyr/+5kJalA/rWEmgV2X
 qGIoScratxXyDBbSTBHtyfs5yNKQCO3O6EsWVKdQ=
X-Gm-Gg: AZFdTZdfrHM1Mf0qTHGrJHliWyqAdwWj/5V8oFJlZvAI1BKtO0aVLR7EZhMcEwbTGPU
 0ey2HvEF+RmPgliE2h7ffT8RB+fZcfBw0YmuiSEFeMLfoCWyDjEuJfkPQFYO4TcKZwUpzJU20Z0
 WKdJc9XAfVSsoR+cM48vW9KJt4tewbJjS5RVXTu5ijPXRqvWlsW8h5SPZxHtYJdtMm+IFZrsptd
 nIt/REQ8Vv+xDLZ0ygUK0cyT96JN17ridx5c/kiTjoNSftB/uikGSLGA2AkpxwYm+7t72DmRTb6
 PKnUGAfytH3ghhWr6tWP4hUB3e71kD9jYKGGwvtRrNtKE0RKrSCatYMhJCNwhJBH0T9mx55iMRb
 e+tUP9uxeu9Q2wEFEeujrpMZ56Um1n6Pwy5w6Ag==
X-Received: by 2002:a05:6830:2b2a:b0:861:5b79:820b with SMTP id
 46e09a7af769-86315b17475mr32529054a34.30.1796057362432; Mon, 30 Nov 2026
 08:49:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
 <d5622a2c-959b-444d-bc05-6c8713716bdf@amd.com>
 <CAN7C2SDjuDsN5Y1SuMPq1oKvgu24jih6A0DtBTu2wRA+QdWwKw@mail.gmail.com>
 <55ce4d1e-d0cf-478e-bde1-90e3a17592e8@amd.com>
 <CAN7C2SCYnNK82fp9wk0sQpPip63EgOLiVVju9pE2sWkhN3ps+A@mail.gmail.com>
 <472c3ce9-94e3-4d04-bc30-646e34ea38e9@amd.com>
 <CAN7C2SBacPjuEKzunJ1JRfa=YvE+KZGt-Kw9OctvHxS4Krjmcw@mail.gmail.com>
 <15f9fe75-f2e7-4fa6-befc-2ba628d6a49d@amd.com>
In-Reply-To: <15f9fe75-f2e7-4fa6-befc-2ba628d6a49d@amd.com>
From: Sune Brian <briansune@gmail.com>
Date: Tue, 1 Dec 2026 00:49:10 +0800
X-Gm-Features: Aa3M54oa0j9tFM_5HSYrNJ8LbTJROYU2Ja9M7CGj_2nXLEb8GdOUSWYgGTe5btU
Message-ID: <CAN7C2SDc_6Y99obLN34JpUc8LEaRCBt=L1uxRmZ8J4OmnryL+A@mail.gmail.com>
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Michal Simek <michal.simek@amd.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

8 years ago this is what you had done.
I had no comment on this old patch as it was done ages ago.
However this should never be started in the first place.
What should be done is each board defines a defconfig + board DTS +
board files accordingly.
Not shared all boards to a single board files with a complete non
realistic command folder.
This is done in other families and boards with configurable CPU/SOC.
Meantime with limited MIO and shared features MIO using a common board
file basically fails when non-existent hardwares is placed on board in
the first place.

This is also why in the version 1 patch I mentioned the board files
are kind of funny.
And I got to use the device-tree naming for the patch rather than
board name+vendor.
The entire standard flow for u-boot is broken from first place. (Which
is my bais or my observation only maybe =3DO )

Again I had no intention to keep pushing the same style patch that was
not going to work on both parties; as you already told me that kept
local is what it should run.
You can actually stop this discussion before your last reply however
with all do respect I reply as well.

Again thanks for the history point out =3D]
Ss mentioned mainters had their own biases and took control of how
patches should be.
And this is totally understood. ^_^

Bests,
Brian

On Tue, Dec 1, 2026 at 12:20=E2=80=AFAM Michal Simek <michal.simek@amd.com>=
 wrote:
>
>
>
> On 11/30/26 16:38, Sune Brian wrote:
> > On Mon, Nov 30, 2026 at 11:14=E2=80=AFPM Michal Simek <michal.simek@amd=
.com> wrote:
> >>
> >>>>> Meantime the default setup can be a template for guidance but
> >>>>> customization is still a priority and config.mk is what's built for=
.
> >>>>>
> >>>>> I think my comments concluded here and if it is still not what the
> >>>>> maintainer feels it should be I am willing to turn this down and pa=
ss
> >>>>> on.
> >>>>> Where the patch history aka mailing will be kept and further-wise i=
t
> >>>>> can be reference or reuse somehow.
> >>>> Extracting two files from zip and copying to expected folder is only=
 one step.
> >>>> (And coding style of that files is horrible too).
> >>>> You likely need also different DT, bitstream handling, etc.
> >>>
> >>
> >> First of all. You sent me private email off mailing list and I have sp=
ent my
> >> time to reply to it. After it you reply to this email and CC public ma=
iling list.
> >
> > I think there is a misunderstanding here.
> > The entire mailing should always show to the public as being private
> > restricted others to trace what is happening.
> > There might be mispress on replies during the replies.
>
> Look at this.
>
> https://lore.kernel.org/u-boot/CAN7C2SBacPjuEKzunJ1JRfa=3DYvE+KZGt-Kw9Oct=
vHxS4Krjmcw@mail.gmail.com/T/#t
>
>
> >>
> >>
> >>> I would like to correct this DT itself is board based + user config
> >>> requirement under u-boot phase.
> >>> Which means it requires a template and under the prepare phase users
> >>> manually configurations.
> >>> This phase user may also have predefined USB or other i2c SPI devices
> >>> that require manually configuring.
> >>> So there is no possible automation in these bases !
> >>> Meantime if early bitstream configuration is required boot.scr would
> >>> also be required under the u-boot phase not SPL.
> >>> So as such the bitstream handoff also requires the user to place unde=
r
> >>> FAT which all these are not placed under the u-boot trunk but a
> >>> partition media.
> >>> As such your arguments have failed completely.
> >>> xxx.bit ->FAT / NOR FLASH
> >>> boot.scr ->FAT / NOR FLASH or even without boot.scr but env
> >>> Both boot.bin and u-boot.img as well must be packed by user or a tool
> >>> in u-boot yet this still requests the user to define the media sd
> >>> card.
> >>> When coming to QSPI-Flash this even requires an on board transfer /
> >>> programmer to bridge which even not what u-boot should handle.
> >>
> >> I am reading it as you agree that there is more configuration required=
 to setup
> >> things properly.
> >>
> >>> At the end u-boot only requires 1 file from XSA to set up the proper
> >>> system like DDR2/DDR3 osc freq. BUSs etc
> >>
> >> And device-tree.
> >>
> >>> I am terribly sorry to hear that the flexibility is not available to
> >>> all u-boot users on ZYNQ 7000.
> >>
> >> If you think that users should be aware what they should be doing plea=
se update
> >> documentation.
> >>
> >> If you want to have all in one solution use distributions/tools like E=
DF,
> >> Buildroot or whatever else you like. This thread is about the ps7_init=
 file, so
> >> you clearly understand how to configure SPL. Two files from the XSA ar=
e needed
> >> to make it work. If documentation is missing something, feel free to s=
end a
> >> patch to improve it.
> >
> > Try to see if any thing I can do, but at this point I am okay you're
> > okay everyone is okay GREAT~
> >
> >>
> >>> I am also 100% not convinced how generic it is possible on current
> >>> "ps7_init_gpl.c" when dual MMC or ULPI or ETH is restricted on limite=
d
> >>> MIO when different setup for ZYNQ7000 series.
> >>> However I am still okay that maintainer biases =3D]
> >>> While it is well known, maintainers had the highest rights to pass or
> >>> hold patches and sometime it may not require any reasoning =3D]
> >> Please keep the discussion technical and avoid sarcasm. doc/CONTRIBUTE=
.rst asks
> >> for respectful exchanges.
> >
> > I am never sarcastic, which is a fact that maintainers do have their
> > own biases on how patches should go.
> > Which is worth pointing out again and again =3D]
> > Adding a smile symbol means not being respectful???
> > I am terribly sorry if you feel any sarcasm.
> >
> > Again I am okay with your final decision =3D]
> Take a look at this one.
>
> commit 6da4f67ad09cd8b311d77b2b04e557b7ef65b56c
> Author:     Luca Ceresoli <luca@lucaceresoli.net>
> AuthorDate: Fri Jun 22 12:40:16 2018 +0200
> Commit:     Michal Simek <michal.simek@amd.com>
> CommitDate: Thu Jul 19 10:49:53 2018 +0200
>
>      arm/arm64: zynq/zynqmp: pass the PS init file as a kconfig variable
>
>      U-Boot needs to link ps7_init_gpl.c on Zynq or psu_init_gpl.c on
>      ZynqMP (PS init for short). The current logic to locate this file fo=
r
>      both platforms is:
>
>       1. if a board-specific file exists in
>          board/xilinx/zynq[mp]/$(CONFIG_DEFAULT_DEVICE_TREE)/ps?_init_gpl=
.c
>          then use it
>       2. otherwise use board/xilinx/zynq/ps?_init_gpl.c
>
>      In the latter case the file does not exist in the U-Boot sources and
>      must be copied in the source tree from the outside before starting t=
he
>      build. This is typical when it is generated from Xilinx tools while
>      developing a custom hardware. However making sure that a
>      board-specific file is _not_ found (and used) requires some trickery
>      such as removing or overwriting all PS init files (e.g.: the current
>      meta-xilinx yocto layer).
>
>      This generates a few problems:
>
>       * if the source tree is shared among different out-of-tree builds,
>         they will pollute (and potentially corrupt) each other
>       * the source tree cannot be read-only
>       * any buildsystem must add a command to copy the PS init file binar=
y
>       * overwriting or deleting files in the source tree is ugly as hell
>
>      Simplify usage by allowing to pass the path to the desired PS init
>      file in kconfig variable XILINX_PS_INIT_FILE. It can be an absolute
>      path or relative to $(srctree). If the variable is set, the
>      user-specified file will always be used without being copied
>      around. If the the variable is left empty, for backward compatibilit=
y
>      fall back to the old behaviour.
>
>      Since the issue is the same for Zynq and ZynqMP, add one kconfig
>      variable in a common place and use it for both.
>
>      Also use the new kconfig help text to document all the ways to give
>      U-Boot the PS init file.
>
>      Build-tested with all combinations of:
>       - platform: zynq or zynqmp
>       - PS init file: from XILINX_PS_INIT_FILE (absolute, relative path,
>         non-existing), in-tree board-specific, in board/xilinx/zynq[mp]/
>       - building in-tree, in subdir, in other directory
>
>      Signed-off-by: Luca Ceresoli <luca@lucaceresoli.net>
>      Cc: Albert Aribaud <albert.u.boot@aribaud.net>
>      Cc: Michal Simek <michal.simek@xilinx.com>
>      Cc: Nathan Rossi <nathan@nathanrossi.com>
>      Signed-off-by: Michal Simek <michal.simek@xilinx.com>
>
> Thanks,
> Michal
