Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CB0606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 02:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qVhZwYjg;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Ubwiw6Gf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E44128562C;
	Thu,  3 Dec 2026 02:44:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sejm1DA5LhAD; Thu,  3 Dec 2026 02:44:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A979E8555C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796265843;
	b=FqEno8iCwykKCOrrYxI3ZJyjZIVM2kB689VpBXI8OAUht8yLQPK3pfIbWYBhZLlLB+fy
	 bLozyqej68e0mu312mq8p4pjn0DPN8KoW7N7QWxFe8Jl2YPnLIaL1VrmxFIJ6hzjypI58
	 9XpbtuwCxv4ZSyfqXi7PxX2YSJ/9lX7zG/WVPJHwrzTKH/6gqrlTqgUBjMogfEKIImPQn
	 IyKW0QKwKFHkU/bIdVExi+mUan38fwASKocxbx85GJ+CqYIZEOw4boKhOncteKJjP/Ruz
	 gFPcSvmOAGkHhxfnSVv/3+b3e78dq941GvcmaxpKNyvmzJVhr/Ja+jGxmwSE2vEqchQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796265843;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=A3E0/0bbzVKv5DNxH6RwHhtv+mf9bl7r5+HucD1pihA=;
	b=dfJvLlXFrfv14FhYNfHJkd97NeEAwaYYw9jhIkPMw5l+EclQmCcKmhPQ0WFswtbxx7oe
	 wmNJ+rWfzFvhIPgoRzFDbuL0ttnj1ThKQ2kOYuH7ksawHeW/5ih8vYkTY5PfyqCnkJ9Vv
	 dOxbg7rbeVLM8Lez0thUi9Xza8vRCwrscD6a16KG1hwzwmTL8Q1tu2m8ACdrmfyC2OEkP
	 G4EFRO4AfixV15V/M4TYVTpKB+WfKZn+xlElw0x+4VA9OIhZak8RGLD6AvA9vJ5jsI5Eu
	 5zsuGeGRR8CQAnZ6WjmdJIky18e/lLOaJroquTDrnnZ9lKAViAx8qt2ovGlpyWx4tew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796265843;
	bh=A3E0/0bbzVKv5DNxH6RwHhtv+mf9bl7r5+HucD1pihA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qVhZwYjgDLtQMLUcbn6oaNRCLhuWJdnE85NdX2ho0k6kVFEcI88ChsEb8o6bgrfIX
	 /NkOLorF7ywT4E6rz57hLFSWLdDLCGp3eWDJIlX137E3lOxajYy5Q/nHXvgwT0OLmr
	 Q6humcMmvB4SMrjiTEZEt7rm1toRVnczP4822JRFVDZgVbtD0VX9mY9HY4iSjdnASu
	 0MHqCSWbsIOjJyBnUZZL0ezPLlq2pGriixVISv0/H4QTEZAZ8LIl68RWkugfkl9s0I
	 vmogTNiVimZ4o24iyFHKIm/Y65nOk+ScZvAWFAjxtwsy0a1866T7vDv10ikQ+AkHRs
	 hQsBQfvjz/5kA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A979E8555C;
	Thu,  3 Dec 2026 02:44:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CA7762B1
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:44:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BBF7D50890
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:44:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9O7aeWB5p3cy for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 02:44:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1F8F75088B
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b12b; helo=mail-yx1-xb12b.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=Ubwiw6Gf
Received: from mail-yx1-xb12b.google.com (mail-yx1-xb12b.google.com
 [IPv6:2607:f8b0:4864:20::b12b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1F8F75088B
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:44:00 +0000 (UTC)
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67db8985419so4178888d50.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 18:44:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796265839; x=1796870639;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=A3E0/0bbzVKv5DNxH6RwHhtv+mf9bl7r5+HucD1pihA=;
 b=Ubwiw6GfSnB4yeccv98a0JnL1BKV6A2/kGd9YvI2SZP/Dyp4/Z4az0eXaS20w6PSZs
 xg+P0wEBQLKOZK40ByCGkLSgOuxWgGQbhucAsiqy+ea+WL2Ixn/mfj6qP/ODDpLGxOS+
 PdGlv4JEtVlU3xq5SFY1GkLFhEMkizLOs5+ELjM8Znrze44B84z+7JfUQULSkczf43CS
 +qFFAGH/vCISnczuS7MV/dFJLi9T59K05DWOORY6V+xDFT3eT9XrPmRzL6LsWxOqC0WI
 w+OaHv5Q8180IP8ARjXU36JyTx1u9TAzXvl8t3Qy7h+hWR5G9xf8azUFrIiUs6jIDjjQ
 ZMRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796265839; x=1796870639;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=A3E0/0bbzVKv5DNxH6RwHhtv+mf9bl7r5+HucD1pihA=;
 b=Lhcy3poGpqQeo11o4AMwMSfQdxbdXA6H/JbG6SOvyUAAOG1WIKkqMKcWvTg/QRQbIK
 0t9uZBePqdK+AwnaNKGAPB/cLxLzzPecC76lMOwLoOgKgMpEwnlccPj/6xRG+Yc+IYvj
 lSpQnJQyt1mVDis0qarcK2aI+/dGzO8dKnhGQksEUmVu1k30OKiWCC+6WtuRRS7yGCy1
 45OGylTm/Z9Ioa2DT5xsnPY1ypg70/asDK3oBXRfaW9445SE4ol1Yc9bhu5HHL/X0ZLI
 QVxNEghQtEreRn8bpIUf3KIsNF9P34UZCjTBnGJoLG/i0BK6hOzvYJX8ZtOdRgoVh9nZ
 7uvw==
X-Forwarded-Encrypted: i=1;
 AL+hErEZdJI0WfJUSr0VnpunVWSravTwKaSV9Vmpj72I2vikgDQ/TBT1vpqwjMpGMUen8SD0PymzKmk=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9Z3zxnuiSY5QcsWapXdk2B3F/KuYy7rQ6DQxKkeCXr31E8zQly
 iLI6i06Sa4ZSlc1s0SPJ7Ice2zcU2ToBcjPmdjw05Py0DKIkdYtkeXRs91x93uE/DFG2yNKe2LO
 Uk2Tw2eF2kKCmP3YYzo982NbMYHrRXwq6DCOP+QI75w==
X-Gm-Gg: AZFdTZfTQMLZy56TO6AebZiIp2G2t3ObXm6iO0ySmHXyL2yFTx0c8Vtcp2Y537R7dgy
 Zf+FdMyCPJzAjCcqehpVp6DkwSyPJ5NR4ei3LhnU+BIPOH8iRV1fALWE3FMKpLNj41qOClqc3fh
 uxSPepIDnFhkU4PCUUoFaGo+5BVlWnDencKxr8P981/D+FKhRvzvGgD1RW3pKzN45+UNGUeCQqd
 jAV1A6AngVaq4hkEn6WrNE5cc1j7VYYIyjnqD81xfwaI1tdOEaazJjR9H3g3phyduRFSs50E1xq
 cBCoh8NZAIMO1Ke4++DVy3tttFGauVuEa9tmTx8QmEcS6pP2NppAurQbNRC+mIVipNgucde7Egb
 TwUfXMXTtUCcloyGQVlAGVswVASaC1a1TkyWu69Dt73Ey/GwzziY+EWBYtGxToqTeTKygMYH42c
 Zm7RlTaX6FdZPqkyNVB5UcTSX1Lg==
X-Received: by 2002:a05:690e:438c:b0:67c:2396:3243 with SMTP id
 956f58d0204a3-67df441041dmr15230469d50.29.1796265839293; Wed, 02 Dec 2026
 18:43:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-mimsic_maplic_fixup-v3-1-e028e28fb958@oss.tenstorrent.com>
 <awAlGMMg-6tcb1N7@pie>
 <CAEev2e9SdqXvipxXGXFjLqe77RA=LsbGSY8AFnL9VbbYAC0ZJQ@mail.gmail.com>
 <awB-PvfuEDIu_t0l@pie>
 <CAEev2e-SFv-CLxBYZ6CfPPs__BggKc3AsH5PnhNF9uXo_FccXQ@mail.gmail.com>
 <CAAhSdy2faWHx401xHTKQm7xARJt9XiK_fHbzq7LOP_uY2MdnLQ@mail.gmail.com>
 <awcToyC5PCkhpPnI@pie>
In-Reply-To: <awcToyC5PCkhpPnI@pie>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Wed, 2 Dec 2026 20:43:48 -0600
X-Gm-Features: Aa3M54q66UKp5Vj5yxvfJyNzk9_XOslHhtum0Xo87TdPe7f2pOG7cEk8AoVgAOU
Message-ID: <CAEev2e-RUuBmmy2eJfaDZ6+T=M9cy-2W2EVEDv92n4-7-uJ+vA@mail.gmail.com>
Subject: Re: [PATCH v3] riscv: Disable M-IMSIC and M-APLIC nodes in DT passed
 to next stage in S mode
To: Yao Zi <me@ziyao.cc>
Cc: Anup Patel <anup@brainfault.org>, u-boot@lists.u-boot-project.org, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yao,

On Wed, Nov 25, 2026 at 10:58=E2=80=AFAM Yao Zi <me@ziyao.cc> wrote:
>
> On Wed, Nov 25, 2026 at 08:47:40PM +0530, Anup Patel wrote:
> > On Fri, Nov 20, 2026 at 10:54=E2=80=AFPM Anirudh Srinivasan
> > <asrinivasan@oss.tenstorrent.com> wrote:
> > >
> > > Hi Yao,
> > >
> > > +Anup to this thread
> > >
> > > On Fri, Nov 20, 2026 at 11:07=E2=80=AFAM Yao Zi <me@ziyao.cc> wrote:
> > > >
> > > > On Fri, Nov 20, 2026 at 10:09:49AM -0600, Anirudh Srinivasan wrote:
> > > > > Hi Yao,
> > > > >
> > > > > On Fri, Nov 20, 2026 at 4:47=E2=80=AFAM Yao Zi <me@ziyao.cc> wrot=
e:
> > > > > >
> > > > > > On Thu, Nov 19, 2026 at 09:47:07AM -0600, Anirudh Srinivasan wr=
ote:
> > > > > > > When U-Boot is running in S mode, the DT passed to the next S=
 mode stage
> > > > > > > can either be the bundled in DT U-Boot and the previous M mod=
e stage
> > > > > > > use, or be loaded by U-Boot from some boot media. In the form=
er case,
> > > > > > > the M mode stage can fix up the DT to disable the M-IMSIC and=
 M-APLIC
> > > > > > > nodes on an AIA system (for example, OpenSBI does this fixup)=
. These
> > > > > > > controllers are to be managed by M-mode software, so this is =
done to
> > > > > > > prevent S mode software from trying to probe them.
> > > > > > >
> > > > > > > This fixup doesn't happen in the latter case because U-Boot l=
oads a
> > > > > > > fresh DT from boot media. Add a fdt fixup to do this similar =
to OpenSBI.
> > > > > > > This gets rid of prints like this during linux boots.
> > > > > > >
> > > > > > > [    0.000000] riscv-imsic: interrupt-controller@a0000000: no=
 parent irqs available
> > > > > > > [    0.000000] riscv-imsic: interrupt-controller@a0000000: fa=
iled to setup state (error -22)
> > > > > > > [    0.000000] OF: of_irq_init: Failed to init /soc/interrupt=
-controller@a0000000 ((____ptrval____)), parent (____ptrval____)
> > > > > > >
> > > > > > > [   10.727605] platform cc000000.interrupt-controller: deferr=
ed probe pending: platform: supplier a0000000.interrupt-controller not read=
y
> > > > > > >
> > > > > > > Reviewed-by: E Shattow <e@freeshell.de>
> > > > > > > Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorren=
t.com>
> > > > > > > ---
> > > > > > > Changes in v3:
> > > > > > > - Reword commit title to say M-APLIC/M-IMSIC and drop referen=
ces to M Mode to avoid any confusion
> > > > > > > - Link to v2: https://patch.msgid.link/20261119-mimsic_maplic=
_fixup-v2-1-e29e04bf1b76@oss.tenstorrent.com
> > > > > > >
> > > > > > > Changes in v2:
> > > > > > > - Rename riscv_aia_mmode_aplic_imsic_fixup to riscv_aia_mimsi=
c_maplic_fixup
> > > > > > > - Drop most references to OpenSBI/Linux in commit message and=
 just use M-mode/s-mode software
> > > > > > > - Link to v1: https://patch.msgid.link/20261118-mimsic_maplic=
_fixup-v1-1-52dea8f39779@oss.tenstorrent.com
> > > > > > > ---
> > > > > > >  arch/riscv/lib/fdt_fixup.c | 86 ++++++++++++++++++++++++++++=
++++++++++++++++++
> > > > > > >  1 file changed, 86 insertions(+)
> > > >
> > > > ...
> > > >
> > > > > > > + * riscv_aia_mimsic_maplic_fixup() - Disable M-APLIC and M-I=
MSIC nodes in DT
> > > > > > > + * @fdt: Pointer to the device tree in which nodes are to be=
 disabled
> > > > > > > + *
> > > > > > > + * On RISC-V AIA systems, M-mode software manages the M-APLI=
C and M-IMSIC.
> > > > > > > + * If S-mode U-Boot loads a device tree from boot media, the=
 DT nodes for these
> > > > > > > + * could still be enabled, so fixup the DT to disable these =
nodes before passing
> > > > > > > + * it to the next S-mode stage.
> > > > > > > + *
> > > > > > > + * Return: 0 on success or error otherwise.
> > > > > > > + */
> > > > > > > +static int riscv_aia_mimsic_maplic_fixup(void *fdt)
> > > > > > > +{
> > > > > > > +     int offset, err;
> > > > > > > +
> > > > > > > +     /* Disable M-IMSIC in APLIC-IMSIC configuration */
> > > > > > > +     fdt_for_each_node_by_compatible(offset, fdt, -1, "riscv=
,imsics") {
> > > > > > > +             if (riscv_node_handles_mmode_external_interrupt=
s(fdt, offset)) {
> > > > > > > +                     err =3D fdt_status_disabled(fdt, offset=
);
> > > > > >
> > > > > > Should we use "reserved" instead of "disabled"? Quoting the dev=
icetree
> > > > > > specification,
> > > > > >
> > > > > > > "disabled"
> > > > > > >       Indicates that the device is not presently operational,=
 but it
> > > > > > >       might become operational in the future (for example, so=
mething
> > > > > > >       is not plugged in, or switched off).
> > > > > > >
> > > > > > > "reserved"
> > > > > > >       Indicates that the device is operational, but should no=
t be
> > > > > > >       used. Typically this is used for devices that are contr=
olled by
> > > > > > >       another software component, such as platform firmware.
> > > > > >
> > > > > > Another possible problem is that these loops overrides the stat=
us
> > > > > > unconditionally, turning already "reserved" devices into "disab=
led".
> > > > >
> > > > > I don't think we should be using reserved here. OpenSBI sets the =
node
> > > > > to disabled, so we should be doing the same thing.
> > > > >
> > > > > I'll add a check to see if the node is enabled and disable it onl=
y then.
> > > >
> > > > I think this is probably an OpenSBI defect, please try raising this=
 to
> > > > OpenSBI upstream.
> > >
> > > Hello Anup, I've added you to this thread as you had added the code t=
o
> > > OpenSBI that marks M-APLIC and M-IMSIC nodes as disabled. This curren=
t
> > > patch does the same for a DT that U-boot loads from boot media (hence
> > > is missing the fixup OpenSBI does) and passes to linux.
> > >
> > > Do think these nodes should be marked as "reserved" instead? It seems
> > > that "reserved" is to be used for devices controlled by different a s=
w
> > > component, which seems to line up with what's happening here.
> >
> > The next stage after OpenSBI is S-mode so that's why OpenSBI disables
> > M-APLIC and M-IMSIC DT nodes because S-mode access to these
> > devices is blocked (or disabled). For DRAM where OpenSBI runs, the
> > situation is different because typically we have on DT node for coverin=
g
> > all DRAM banks so disabling this DT node does not make sense. Due
> > to this, OpenSBI marks portion of DRAM as reserved where OpenSBI
> > runs from.
> >
> > To summarize:
> > 1) Disable the DT nodes of devices which are not accessible in S-mode
> > 2) Reserve the portion of DRAM which is not accessible in S-mode
>
> I think you might misunderstand the things which we're talking about.
> "Marked as reserved" here means change values of their status property
> to "reserved", which has nothing to do with reserved-memory nodes.
>
> "reserved" is defined to be a possible choice of status property in the
> devicetree specification[1], and represents
>
> > > > > > > "reserved"
> > > > > > >       Indicates that the device is operational, but should no=
t be
> > > > > > >       used. Typically this is used for devices that are contr=
olled by
> > > > > > >       another software component, such as platform firmware.

In the end, which option we pick here doesn't matter (as long as it's
not status =3D "okay"). To keep this series moving, I'll submit a new
version where I set the nodes to "reserved". Hope that is that okay,
Yao.

Regards
Anirudh Srinivasan
