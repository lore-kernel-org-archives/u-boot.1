Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9417606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 14:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JY5NliQb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kc1/iroo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E3BF8095E;
	Mon, 30 Nov 2026 14:19:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5y5kCEjfhz12; Mon, 30 Nov 2026 14:19:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E25B7809EE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796048345;
	b=hXH+VgbrqSoDPmV8f29zvswuDXxo04+CWO2JplYp0BT+gHjl/EtyvJgELdFr4T7IRRb6
	 SlY7ly24Ts06qofXKyCN+MAA5B3djYJhMmRaLxY+tPhoq5niVzeYr97QP6OB+Yu7+9UWw
	 3RBbC9RvUDktwWhdW1rrmd6nBOColOFqGa06SJVhhWtTyucMVZTgAmbi0glcEVYrkdQ4e
	 PMYWki4Ze6sYiEc2VkT6R9rmYTBl9T8OVG+rUfXCdeOdFrmUKopUJqNLPYty+/FhL/m6G
	 S2Zdaba3StP0BQRLfanK8+aRPnHMv0mvo5or3MKcBpD/+iD18sq3QqZ4PaZIWFO1q/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796048345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WVWYhRZ749KcJj5yz4RVjRhhwnrnHkN9LWgmu0xaz6o=;
	b=QSj5CvWPQuACOLplHTcm0r5wlYh66ZsVFcI+WK+4pvDGveUoRDuH4pdDWiHUZC80k70S
	 tWC5Xh++ldDqMVYspBHkhGB3pkCwI9GgIvffwTKhK27gYicMCaJAwDSGkfHsO8TpWuDvO
	 l+x4GLprx7OZbznHD5oAJbosTaSshhh7F3GfucPdx08Zpl6ICU4zAB5bc47YmQ7u9h2j5
	 SDKFWMlYZh/9c4uhGtkVmwQyjlyDuR6o4lnqo9nwhKGL3E/0CMoeXZ1GiLmNWjcXS2Ays
	 I1ZOxaXf3xO6gb6v6WbKbWeLxcFMisoInyj2YD+tZ4RI1r7pk58WoAkh3C4GXIQ5mmA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Kc1/iroo";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796048345;
	bh=WVWYhRZ749KcJj5yz4RVjRhhwnrnHkN9LWgmu0xaz6o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JY5NliQb1ERzsARSWI+h06R7my1GPXj1OfF6bscsHdBdgAfXy2BNOqKwkl2HoCIow
	 /GaQ5smGPx+ZJYMadeFZUZeBR0s+rqhobtDi3SswauHtCzoQmxEBdHRRgHzMLvEiRP
	 bs2IOJlEnf2WQrP71nSv3j74z0U1e3ej1dClA4cwmR7pOL04XRQNVmnfi5w9JuH2zO
	 Z8SQ9RgVtLfbF89al8JXwru+ooDF6JDp9Lg4me0Ci8hktf9GlLSz5q9zVM7UP6C8io
	 19or9uow1VomSdpLIcvILnoFtsB0nAoKaYMLIoaDizKnT0VybUYGHvAhAFknZ5nL6G
	 2ztdA1sZQDemg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E25B7809EE;
	Mon, 30 Nov 2026 14:19:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B16A4A11
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:19:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 96BB6809EE
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:19:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ll9SgSYhcEd0 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 14:19:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6FAF78095E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::334; helo=mail-ot1-x334.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Kc1/iroo
Received: from mail-ot1-x334.google.com (mail-ot1-x334.google.com
 [IPv6:2607:f8b0:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6FAF78095E
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:19:00 +0000 (UTC)
Received: by mail-ot1-x334.google.com with SMTP id
 46e09a7af769-862b76e3c8cso4593709a34.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048340; x=1796653140;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WVWYhRZ749KcJj5yz4RVjRhhwnrnHkN9LWgmu0xaz6o=;
 b=Kc1/irooWTw9WMqq76Ukbqcj+K/GfVA1Ox1BG3wOWUHsFQuuDNciC+coHjgIrRCT7a
 k1CpWDagNDFCszYgMo7tYuxQ9ndNphg1ZhRQfr7XMDq4pC0kvQY1oGDTdGTiwqgGLuQ5
 jRk7ORAhOcEZE7L+ITMXsfkTwG1LpYsvdyOUfhneBsfqF2a9vtdMdRcKoHnI3mY9CUCa
 mu5pz7gNeeAtHmlXUpf5zPmUTGc551Thaz7d/t1rcYmqmE5n1mbbAobvKE0hNGbT5gtz
 S9ASkMC0eUqrbwPoyBpy5Sn+gMJCdhRsUjGmi57va2dmZbyJELTpf/4UpgP5JkfE/r6S
 LnvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048340; x=1796653140;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WVWYhRZ749KcJj5yz4RVjRhhwnrnHkN9LWgmu0xaz6o=;
 b=1xv70bS2HpO52HJsuo86GOQbq/k1DvBbc1Mw0IxQh8rpQ4bKxpHJhyWeLgcavuz71R
 VfJW+0rOgJdxaFPGhCaSVfNEUQyasPAMcr0dRhpcsHQj6Ser4/dAnYjbbG+V0VMzPY19
 ZrtLeI7Em+q7IagQ8u8z3w2RwMQYE1DKq8pLFLJjf1gOaKzdMM7g0utzGh+9G4StXEtt
 nmxA6kZCeSfzukyaXBnc8ahXShTUrszKgoZ6qqEsq8V6AgJgqYzcYBZRgpPQqFKxfXtN
 BFyD662Ubx6HR9rF4BJnMARqfDFAXkjmtd/ciKYAuYngZjYwHrwhmiZyYKnedvQia+0J
 bdAw==
X-Forwarded-Encrypted: i=1;
 AL+hErFxJNFSVw8gd00kBNc9cu1YQ2xGrC1uCCVnQ0Md5kOoRZC6KpMnmmtZvmC/ClysHpY2P5dYBe8=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9GJMim/BiU3WbKUdsdIe417uEIkGwA6IEThi+FuWjUi/gOlpQ+
 wi1qvufU6+tvxHGOH/1A4ZMmHN6VmLlPtFoG+UT4jxqZCdAnZSJr40fmaDs9tnyfIN321ejLzXK
 CuIWftGmFbI4b4/J9VPNFg5vhbT8oW7I=
X-Gm-Gg: AZFdTZcNlkRqX56oTSHX2kWX9JiFe622XbJ8uK8jlmacG+1FiQ871CxDzR7QuAtO8VR
 8qdiTz8M6Hs4Sh1UhQ+4iuwysrJSAWrys+BHpVoxCR83YXajQFMW7Xuc3kwxsv4IuA23Js92fnR
 u9Gczpn0CyedcGdaSnAYuHNth6WKvAxys4GCuCQYYTCHxFmexJaBDIJAi0XdJXBjqLiv6tr0eV0
 sy5TUmx9GvBoWg3TDoWYCUYsR/FUVkWFuGbT12RbahDn7K0gpLgIKKCe8UKe1J37HFeOtstOV1M
 ci3TiJ9RcnwHNj0UbwPkQ2mboL95UnyDdwP2FfOIU2SEg+u0FUR7lJ1KItjuT8nvyFUuGZMjOy0
 6gR3tSwFV3SZHH/10Yi4B2/n11LslwmgKko8oamvx2WndLy5hTCMfTCavZOY=
X-Received: by 2002:a05:6830:34a9:b0:81b:864b:7f02 with SMTP id
 46e09a7af769-863152c7008mr37283229a34.2.1796048339728; Mon, 30 Nov 2026
 06:18:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
 <BR0PR05MB04913253E4BFD86AC00E25D6A3834E2@BR0PR05MB049132.eurprd05.prod.outlook.com>
In-Reply-To: <BR0PR05MB04913253E4BFD86AC00E25D6A3834E2@BR0PR05MB049132.eurprd05.prod.outlook.com>
From: Sune Brian <briansune@gmail.com>
Date: Mon, 30 Nov 2026 22:18:48 +0800
X-Gm-Features: Aa3M54p1qObx0ppno3Xh3_BBwpLjzPPm6MRkuJ1Nb2ko2t_HppsmIgAnQ-mIja0
Message-ID: <CAN7C2SA133_r=MjAb3-i9U3FNjLpbj1uLLbfcLVYKRkseaMX9w@mail.gmail.com>
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Maarten Brock <Maarten.Brock@sttls.nl>
Cc: Michal Simek <michal.simek@amd.com>, Tom Rini <trini@konsulko.com>, 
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Not my call on patch passing out or not.
As Michal said having what you feel good locally is okay with me =3D]
But I am also willing to share out even it is turn down either it is
handy or not at least I can use u-boot without the needs of petalinux
that waste my entire disk spaces =3D]
TBH it is just an ARM CPU and there is nothing to restrict it from
using u-boot in the first place.
SPL+U-Boot is more than enough =3D]

ENJOY
Thanks,
Brian

On Mon, Nov 30, 2026 at 7:44=E2=80=AFPM Maarten Brock <Maarten.Brock@sttls.=
nl> wrote:
>
> Hello Sune,
>
> I fully agree with you.
>
> > -----Original Message-----
> > From: Sune Brian <briansune@gmail.com>
> > Sent: Monday 30 November 2026 12:12
> > To: Michal Simek <michal.simek@amd.com>
> > Cc: Tom Rini <trini@konsulko.com>; Ilias Apalodimas <ilias.apalodimas@l=
inaro.org>; u-boot@lists.u-boot-project.org
> > Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA fl=
ow
> >
> > On Mon, Nov 30, 2026 at 4:03=E2=80=AFPM Michal Simek <michal.simek@amd.=
com> wrote:
> > >
> > >
> > >
> > > On 11/12/26 07:17, Brian Sune wrote:
> > > > Adds XSA handoff for ZYNQ core modifications.
> > > >
> > > > User now can place XSA file next to the board folder where auto
> > > > generated from Vivado build flow.
> > > >
> > > > Signed-off-by: Brian Sune <briansune@gmail.com>
> > > >
> > > > Changes for v2:
> > > > - Add HANDOFF_EXEC gate script run or not
> > > > ---
> > > >   arch/arm/mach-zynq/config.mk | 108 ++++++++++++++++++++++++++++++=
+++++
> > > >   1 file changed, 108 insertions(+)
> > > >   create mode 100644 arch/arm/mach-zynq/config.mk
> > > >
> > > > diff --git a/arch/arm/mach-zynq/config.mk b/arch/arm/mach-zynq/conf=
ig.mk
> > > > new file mode 100644
> > > > index 00000000000..126369b3792
> > > > --- /dev/null
> > > > +++ b/arch/arm/mach-zynq/config.mk
> > > > @@ -0,0 +1,108 @@
> > > > +# SPDX-License-Identifier: GPL-2.0+
> > > > +#
> > > > +# Brian Sune <briansune@gmail.com>
> > > > +#
> > > > +# HANDOFF_EXEC
> > > > +# ------------
> > > > +# Unset      - skip handoff XSA preparation.
> > > > +# Set        - HANDOFF_EXEC=3D , skip handoff update operation.
> > > > +#      HANDOFF_EXEC=3D0, skip handoff update operation.
> > > > +#      HANDOFF_EXEC=3D1, do handoff update operation.
> > > > +#
> > > > +# HANDOFF_PATH
> > > > +# ------------
> > > > +# Unset - Board path where ###.xsa locates and "ps7_init_gpl.c" sh=
ould be placed.
> > > > +# Set   - Custom path points to "###.xsa" file.
> > > > +#
> > > > +# HANDOFF_KEEP
> > > > +# ------------
> > > > +# Unset      - Clean ps7_init_gpl files.
> > > > +# Set        - HANDOFF_KEEP=3D , Clean ps7_init_gpl files.
> > > > +#      HANDOFF_KEEP=3D0, Clean ps7_init_gpl files.
> > > > +#      HANDOFF_KEEP=3D1, Backup header files and rename to "ps7_in=
it_gpl.c.handoff_backup.<timestamp>".
> > > > +#
> > > > +# Version Log
> > > > +# -----------
> > > > +# Date - 2026/11
> > > > +# 1.0.0 - Initial Release XSA handoff for custom boards and existi=
ng boards
> > > > +# 1.0.1 - Add HANDOFF_EXEC to gate: immediately escape on HANDOFF_=
EXEC =3D/=3D 1
> > > > +#
> > > > +
> > > > +ifeq ($(CONFIG_ARCH_ZYNQ),y)
> > > > +ifeq ($(HANDOFF_EXEC),1)
> > > > +archprepare: zynq_handoff_prepare
> > > > +endif
> > > > +endif
> > > > +
> > > > +define COMMENT_C_FUNC
> > > > +     FILE_PATH=3D"$(2)"; \
> > > > +     TEXT_MATCH=3D$$(printf '%s' "$(1)" | sed 's/(/\\(/g'); \
> > > > +     C_FUNC_HEAD=3D$$(awk "/$$TEXT_MATCH/ {{print NR; exit}}" "$$F=
ILE_PATH"); \
> > > > +     if [ -n "$$C_FUNC_HEAD" ]; then \
> > > > +             C_FUNC_HEAD=3D$$((C_FUNC_HEAD - 1)); \
> > > > +             C_FUNC_TAIL=3D$$(awk -v start=3D"$$C_FUNC_HEAD" '/^\}=
/ {if (NR > start) {print NR; exit}}' "$$FILE_PATH"); \
> > > > +     fi; \
> > > > +     if [ -n "$$C_FUNC_HEAD" ] && [ -n "$$C_FUNC_TAIL" ]; then \
> > > > +             sed -i "$$C_FUNC_HEAD,$$C_FUNC_TAIL s/^/\/\//" "$$FIL=
E_PATH"; \
> > > > +             echo "[INFO] Commented out lines $$C_FUNC_HEAD and $$=
C_FUNC_TAIL."; \
> > > > +     fi
> > > > +endef
> > > > +
> > > > +zynq_handoff_prepare:
> > > > +     @set -- $$(awk -F'"' ' \
> > > > +             /^CONFIG_SYS_VENDOR=3D/ {v=3D$$2} \
> > > > +             /^CONFIG_DEFAULT_DEVICE_TREE=3D/ {b=3D$$2} \
> > > > +             END {print v, b}' .config); \
> > > > +             VENDOR=3D$$1; \
> > > > +             BOARD=3D$$2; \
> > > > +             if [ -z "$$VENDOR" ] || [ -z "$$BOARD" ]; then \
> > > > +                     exit 0; \
> > > > +             fi; \
> > > > +             BOARD_DIR=3D$(srctree)/board/$$VENDOR/zynq/$$BOARD; \
> > > > +             if [ "$$HANDOFF_PATH" ]; then \
> > > > +                     echo "[INFO] Using manually specified handoff=
 folder: $$HANDOFF_PATH"; \
> > > > +             else \
> > > > +                     HANDOFF_PATH=3D$$BOARD_DIR; \
> > > > +                     if [ ! -d "$$HANDOFF_PATH" ]; then \
> > > > +                             exit 0; \
> > > > +                     fi; \
> > > > +                     echo "[INFO] Try auto-detected handoff XSA: $=
$HANDOFF_PATH"; \
> > > > +             fi; \
> > > > +             TEMP_DIR=3D$$(mktemp -dp "$$BOARD_DIR/"); \
> > > > +             trap 'rm -rf "$$TEMP_DIR"' EXIT; \
> > > > +             XSA_FILE=3D$$(ls $(srctree)/"$$HANDOFF_PATH"/*.xsa 2>=
/dev/null | head -n 1); \
> > > > +             if [ -z "$$XSA_FILE" ]; then \
> > > > +                     exit 0; \
> > > > +             fi; \
> > > > +             echo "[INFO] XSA: $${XSA_FILE##*/}"; \
> > > > +             unzip -q -o "$$XSA_FILE" ps7_init_gpl.c -d "$$TEMP_DI=
R/"; \
> > > > +             if [ ! -f "$$TEMP_DIR/ps7_init_gpl.c" ]; then \
> > > > +                     echo "[WARM] XSA unzip unsuccessful."; \
> > > > +                     exit 0; \
> > > > +             fi; \
> > > > +             if [ "$${HANDOFF_KEEP:-0}" !=3D "0" ]; then \
> > > > +                     echo "[INFO] Preserving old GPL files..."; \
> > > > +                     TIMESTAMP=3D$$(date +%Y%m%d_%H%M%S); \
> > > > +                     for f in "$$BOARD_DIR"/*.c; do \
> > > > +                             [ -e "$$f" ] || continue; \
> > > > +                             echo "[INFO] $$f -> $${f%.c}.c.handof=
f_backup.$$TIMESTAMP"; \
> > > > +                             mv "$$f" "$${f%.c}.c.handoff_backup.$=
$TIMESTAMP"; \
> > > > +                     done; \
> > > > +             else \
> > > > +                     echo "[INFO] Clean old GPL files..."; \
> > > > +                     if ls "$$BOARD_DIR"/*.c >/dev/null 2>&1; then=
 \
> > > > +                             rm "$$BOARD_DIR"/*.c; \
> > > > +                             echo "[INFO] Removed old GPL file..."=
; \
> > > > +                     fi; \
> > > > +             fi; \
> > > > +             sed -i 's|#include "ps7_init_gpl.h"|#include <asm/arc=
h/ps7_init_gpl.h>|g' "$$TEMP_DIR/ps7_init_gpl.c"; \
> > > > +             echo "[INFO] Masking GPL unused functions..."; \
> > > > +             FUNC_NAME=3D"ps7_config(unsigned"; \
> > > > +             $(call COMMENT_C_FUNC,$$FUNC_NAME,$$TEMP_DIR/ps7_init=
_gpl.c); \
> > > > +             sed -i 's/^ps7_debug(/ps7_debug(void/g' "$$TEMP_DIR/p=
s7_init_gpl.c"; \
> > > > +             sed -i 's/^ps7_post_config(/ps7_post_config(void/g' "=
$$TEMP_DIR/ps7_init_gpl.c"; \
> > > > +             sed -i 's/^ps7_init(/ps7_init(void/g' "$$TEMP_DIR/ps7=
_init_gpl.c"; \
> > > > +             sed -i "/For delay calculation using global timer/,\$=
$d" "$$TEMP_DIR/ps7_init_gpl.c"; \
> > > > +             sed -i "/int\nps7_config/,\$$d" "$$TEMP_DIR/ps7_init_=
gpl.c"; \
> > > > +             mv "$$TEMP_DIR"/*.c "$$BOARD_DIR"; \
> > > > +             echo "[INFO] Moved new GPL file.";
> > >
> > >
> >
> > > I am not convinced that this is good workflow which should be wired v=
ia
> > > config.mk. XSA is not changing and it is pretty much preparation step=
. Obviously
> > > if you develop new board it is changing more but then it settle down.
> >
> > I have a different experience or maybe (maybe) misunderstanding.
> > XSA is bound to the PS setup where the AXI master slave
> > high-performance could be changed accordingly.
> > Based on such even the same board with different user and application
> > would undergo a PS reconfiguration on bits and flags.
> >
> > Based on such a background Board X will never use the same XSA from
> > first place even if it finishes development on party A.
> > Then party B, C, D, E etc have its own design but the same model dev bo=
ard etc.
> > Remember this is socfpga not soc only so the fpga is what will change
> > and of course argue may say that leaving AXI channel on is not
> > harmful.
> > However, a clean and proper system should always set up the required
> > resources and turn off those which are not needed.
> >
> > So this said agree and disagree happens.
> >
> > >
> > > I think it can be nice script placed to
> > > https://git.u-boot-project.org/u-boot/u-boot-extras/
> > > as your workflow patch which you want to share with others.
> > >
> >
> > I think tools are global space and not board specific areas for u-boot
> > and as mentioned the XSA handoff itself will always require the same
> > board but different designs and users.
> >
> > > I can't see any issue if you want to place ps7 cleanup script only to=
 tools folder.
> > >
> > > I also don't have a problem if you update Zynq documentation to descr=
ibe this
> > > preparation step better.
> >
> > Placing it in a tool and completely removing the flow of .mk
> > completely breaks my original idea on how soc-fpga should prepare the
> > u-boot.
> >
> > Meantime I fully respect the comment you made but I still disagree
> > with the tool placement point.
> > Which it is sad to say
> >
> > Thanks,
> > Brian
> >
> > >
> > > Thanks,
> > > Michal
>
> It is not only the PS configuration (AXI, EMIO, etc.) but also what IP bl=
ocks you place in
> the Block Design. Extra UARTs, SPI, Ethernet, etc. are described in the X=
SA and result in a different
> device tree. Every new project based on the same board starts with a new =
Block Design.
>
> Kind regards,
> Maarten
>
