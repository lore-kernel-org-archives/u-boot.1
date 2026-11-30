Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D942606A327
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 14:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iW6zH4xy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JFSaYHYL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E1B280E16;
	Mon, 30 Nov 2026 14:04:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rjpzbRvY6C_V; Mon, 30 Nov 2026 14:04:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AD70680E0B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796047477;
	b=eD3lxXS65IkBWr+LJO/nqVj8VKfHB1ycMOlrUclkekuwMIVd3Vpy/7fZxGV0HOPz36GF
	 zuhhSrVrjLdl9L2JRyFU1Y3T6z3pZWo2MHuJM54wpsMkFt2B3JlQidnHNJaF20uzhuYG/
	 3UZrNX3aQCkoAuKNhzSOrVoGEUrJDFyouwcib5990rlM508T29JPHVzCrVhYOJY/FqnKd
	 8mbYg5j5nIxh9t31ln6+NDHiwzcaWVs2D7YfxRf+l6lypuuf7soU+47v685GZwK63Fy4q
	 lN0dyqJWdbqT8SL8MGTfVaeTyvazuBnho3dtnRwwcW3F5dlUTP07AdbcEwBbIF4rYkg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796047477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=w1eL9oerOCyErS+dtLomRSIA6PwRw83ve+eJ28rNI50=;
	b=l8vipxVl3kf198k88+H1nuNpPwSw3wupDvBetPRIv6k9wkENWiobBVC60UW9P62787un
	 Ebw2i6mW1sOVpYGRKby3PzUh4A285FkJFYvTikqzzoijC8FVz1GDCtwKUTTsl6dNPqar/
	 GWnIAmh/4sSQ1nEesP9QRmr1PXeoDZg9BA+pm1GFYJLWmX+Wzm+baelZnGxr6VcU1szbS
	 pq3dD7/xROSLgEd2uuhDQqcJHQPMStTtrtVOXxskvpZqe4ay70bs371GMqF/1WVeHD4Z0
	 f8aLUzjx2otCyPgbXDiOEIStQM7ZOHL4oQIjOeCsbcHfwknWXtQfHwaZM2jh/aUcqjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796047477;
	bh=w1eL9oerOCyErS+dtLomRSIA6PwRw83ve+eJ28rNI50=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iW6zH4xywuHypw2DDRvA+OpkJ9VlZHouJQlCmAYJs8Zv9tv5os2DK7fzwjC94iuaZ
	 fx6iIjlpW37kgKnivrM4OQ3roSs8SSVLWae3bRXkQi0pCfz+gc9x/qgkrX+Z62+2RM
	 BUlEvIegir8EPZDrdEVMeKzvDC147TQLbaXeu+FUNIaFL1Xa3K2jHIoewTc1LXRul1
	 kaySOky/x1WSoClZDoVs3MkVfsbCG+zS4vh9ZqcmeMm5vlyC16eoTX9RGxw74dwC1O
	 JqntY0sx1r69Pc0iN0M22lbYFLmwm566de5e5QP4zYsz2bR+r/sEvo26wZfa1sZbFu
	 YRFUOyHpELMsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD70680E0B;
	Mon, 30 Nov 2026 14:04:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F89C3C0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:04:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 65A39406A3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:04:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id plEmJCyE2zcJ for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 14:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99BEB40567
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JFSaYHYL
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 99BEB40567
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 14:04:34 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-862df509d48so7786473a34.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 06:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047473; x=1796652273;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=w1eL9oerOCyErS+dtLomRSIA6PwRw83ve+eJ28rNI50=;
 b=JFSaYHYLVGIAnqZme/yc5Lz0IzTvdGHWVj4/B9afBPiKz6MfW7GomFMKSMHeCv9Thz
 msAysKH0G0rGORBCH+oUgyySiRR2w8qNQuN1/SQD7yN2t6KIsTcxrKKePvwWAJn+tdej
 plk0+9Yu6+rnM/F44J6ewdR5LDtG4EchAKeW8k6oqMmcg4AHw3ghOJva7gVf6luI2h98
 Axq8cKSc4FoWBwGn6/pmsbHX3yB7loov7dmCOjxybk9MVKaj6cm/bHq9UtlF3GFiXJpQ
 reexT5jfLyerZw4d58VhIbMbDAwQT1lraPdmeAH7uix4C3i5Hog2EsuTfBx3A5mnsMVj
 +yiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047473; x=1796652273;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w1eL9oerOCyErS+dtLomRSIA6PwRw83ve+eJ28rNI50=;
 b=wu5T7mSmitP+UVv7zblwy4AYHqjFrzdOO1UP/l6e6pQpEmVlM7bCJ3xAXMR59I0x2Y
 v5EiRSmVjxho+qiwtCoO3xy/fWLUiL7GYaZnwLaQGXfRGzSPqgSh9QkYeYYko64eP/p5
 sMyP7d1UMXlkZxPJVLZ+jVcKiQ3xikFa3zbGC/aZllk7/oTbjNwYF1x/c+eT6yBhlm8r
 x7BQlu0iUhStWAOvnpAM+1WT4nWdqK0pgT74rZptAymTFTQtTi8LYBZmhbvZKekxWNNC
 vk2pZENbA76OBvZ4LOCdKG+DmF82LjbLT5tuVA0biInKSBqXsOnkfrbsno+nDgt6uKpY
 4bXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErETknQvJnvhPxRMfqz2Cz9RPO1VvrOKTneY3gnkmUxUkm/XofvRZbF2UZcIMcsZ91vK6vZSuRY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9T8UTVaBJTBPrb5iFljqeL4Fye8Uz1jV1OYCDR1NniW/ebr1MO
 CjTqukhid9kMmegO+KPcJ6ztBKbQq2pmuirNtJQ03gF4c/fZFps/7FYKZDdXuVtuUtMb95fXk7t
 hWQ2BYnKUZ11iDHnnqa6yvwD5MVbDn24=
X-Gm-Gg: AZFdTZfwgQckMWqp+pI5z9MKrGlbvSTFS1nZsqtz46Oq3EZFRxzg1li+X0NaQ9o3mVV
 gErGqYpOWJ+Iw+YQnIJGFkGClyEMPKa9oZfBlRfEmyPbMzu14qwq/PgXJsqvGL4gY7lhgwgwGsv
 5BvmV8n3r8bhFmFeS4V+U9ZU6YEllLsX4Db5JSfJAGMlpOTBTcIQGHRXtEOCqQNoAVVvpmFxABY
 dTSP69kswrPHEKPgrdoIiteaNKsfLABz7u4Op/7KiMEYY2QhQF3EL8xvvegod1PZn7xuW214Qvm
 CAgQEaMbpjg3VzUPG21iP/i7jL2yYBB/+E0a56lQxtzoaA4YhohdT5NQDMtDhnrE2wSFvY6zn8x
 p/nB0XVV+Xc5cxVgpl7vpaRRoAAmYNpZXWh+X+g==
X-Received: by 2002:a05:6830:2543:b0:847:b333:229f with SMTP id
 46e09a7af769-86309211342mr28008059a34.19.1796047472695; Mon, 30 Nov 2026
 06:04:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
 <d5622a2c-959b-444d-bc05-6c8713716bdf@amd.com>
 <CAN7C2SDjuDsN5Y1SuMPq1oKvgu24jih6A0DtBTu2wRA+QdWwKw@mail.gmail.com>
 <55ce4d1e-d0cf-478e-bde1-90e3a17592e8@amd.com>
In-Reply-To: <55ce4d1e-d0cf-478e-bde1-90e3a17592e8@amd.com>
From: Sune Brian <briansune@gmail.com>
Date: Mon, 30 Nov 2026 22:04:21 +0800
X-Gm-Features: Aa3M54qLYFSAoP5MjCYtUEicvyHCCUh_mCZkKvFxw6CU5gSSES6B-D1pq-Ugbu0
Message-ID: <CAN7C2SCYnNK82fp9wk0sQpPip63EgOLiVVju9pE2sWkhN3ps+A@mail.gmail.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 9:36=E2=80=AFPM Michal Simek <michal.simek@amd.com>=
 wrote:
>
>
>
> On 11/30/26 13:37, Sune Brian wrote:
> > On Mon, Nov 30, 2026 at 7:50=E2=80=AFPM Michal Simek <michal.simek@amd.=
com> wrote:
> >>
> >>
> >>
> >> On 11/30/26 12:11, Sune Brian wrote:
> >>> On Mon, Nov 30, 2026 at 4:03=E2=80=AFPM Michal Simek <michal.simek@am=
d.com> wrote:
> >>>>
> >>>>
> >>>>
> >>>> On 11/12/26 07:17, Brian Sune wrote:
> >>>>> Adds XSA handoff for ZYNQ core modifications.
> >>>>>
> >>>>> User now can place XSA file next to the board folder where auto
> >>>>> generated from Vivado build flow.
> >>>>>
> >>>>> Signed-off-by: Brian Sune <briansune@gmail.com>
> >>>>>
> >>>>> Changes for v2:
> >>>>> - Add HANDOFF_EXEC gate script run or not
> >>>>> ---
> >>>>>     arch/arm/mach-zynq/config.mk | 108 ++++++++++++++++++++++++++++=
+++++++
> >>>>>     1 file changed, 108 insertions(+)
> >>>>>     create mode 100644 arch/arm/mach-zynq/config.mk
> >>>>>
> >>>>> diff --git a/arch/arm/mach-zynq/config.mk b/arch/arm/mach-zynq/conf=
ig.mk
> >>>>> new file mode 100644
> >>>>> index 00000000000..126369b3792
> >>>>> --- /dev/null
> >>>>> +++ b/arch/arm/mach-zynq/config.mk
> >>>>> @@ -0,0 +1,108 @@
> >>>>> +# SPDX-License-Identifier: GPL-2.0+
> >>>>> +#
> >>>>> +# Brian Sune <briansune@gmail.com>
> >>>>> +#
> >>>>> +# HANDOFF_EXEC
> >>>>> +# ------------
> >>>>> +# Unset      - skip handoff XSA preparation.
> >>>>> +# Set        - HANDOFF_EXEC=3D , skip handoff update operation.
> >>>>> +#      HANDOFF_EXEC=3D0, skip handoff update operation.
> >>>>> +#      HANDOFF_EXEC=3D1, do handoff update operation.
> >>>>> +#
> >>>>> +# HANDOFF_PATH
> >>>>> +# ------------
> >>>>> +# Unset - Board path where ###.xsa locates and "ps7_init_gpl.c" sh=
ould be placed.
> >>>>> +# Set   - Custom path points to "###.xsa" file.
> >>>>> +#
> >>>>> +# HANDOFF_KEEP
> >>>>> +# ------------
> >>>>> +# Unset      - Clean ps7_init_gpl files.
> >>>>> +# Set        - HANDOFF_KEEP=3D , Clean ps7_init_gpl files.
> >>>>> +#      HANDOFF_KEEP=3D0, Clean ps7_init_gpl files.
> >>>>> +#      HANDOFF_KEEP=3D1, Backup header files and rename to "ps7_in=
it_gpl.c.handoff_backup.<timestamp>".
> >>>>> +#
> >>>>> +# Version Log
> >>>>> +# -----------
> >>>>> +# Date - 2026/11
> >>>>> +# 1.0.0 - Initial Release XSA handoff for custom boards and existi=
ng boards
> >>>>> +# 1.0.1 - Add HANDOFF_EXEC to gate: immediately escape on HANDOFF_=
EXEC =3D/=3D 1
> >>>>> +#
> >>>>> +
> >>>>> +ifeq ($(CONFIG_ARCH_ZYNQ),y)
> >>>>> +ifeq ($(HANDOFF_EXEC),1)
> >>>>> +archprepare: zynq_handoff_prepare
> >>>>> +endif
> >>>>> +endif
> >>>>> +
> >>>>> +define COMMENT_C_FUNC
> >>>>> +     FILE_PATH=3D"$(2)"; \
> >>>>> +     TEXT_MATCH=3D$$(printf '%s' "$(1)" | sed 's/(/\\(/g'); \
> >>>>> +     C_FUNC_HEAD=3D$$(awk "/$$TEXT_MATCH/ {{print NR; exit}}" "$$F=
ILE_PATH"); \
> >>>>> +     if [ -n "$$C_FUNC_HEAD" ]; then \
> >>>>> +             C_FUNC_HEAD=3D$$((C_FUNC_HEAD - 1)); \
> >>>>> +             C_FUNC_TAIL=3D$$(awk -v start=3D"$$C_FUNC_HEAD" '/^\}=
/ {if (NR > start) {print NR; exit}}' "$$FILE_PATH"); \
> >>>>> +     fi; \
> >>>>> +     if [ -n "$$C_FUNC_HEAD" ] && [ -n "$$C_FUNC_TAIL" ]; then \
> >>>>> +             sed -i "$$C_FUNC_HEAD,$$C_FUNC_TAIL s/^/\/\//" "$$FIL=
E_PATH"; \
> >>>>> +             echo "[INFO] Commented out lines $$C_FUNC_HEAD and $$=
C_FUNC_TAIL."; \
> >>>>> +     fi
> >>>>> +endef
> >>>>> +
> >>>>> +zynq_handoff_prepare:
> >>>>> +     @set -- $$(awk -F'"' ' \
> >>>>> +             /^CONFIG_SYS_VENDOR=3D/ {v=3D$$2} \
> >>>>> +             /^CONFIG_DEFAULT_DEVICE_TREE=3D/ {b=3D$$2} \
> >>>>> +             END {print v, b}' .config); \
> >>>>> +             VENDOR=3D$$1; \
> >>>>> +             BOARD=3D$$2; \
> >>>>> +             if [ -z "$$VENDOR" ] || [ -z "$$BOARD" ]; then \
> >>>>> +                     exit 0; \
> >>>>> +             fi; \
> >>>>> +             BOARD_DIR=3D$(srctree)/board/$$VENDOR/zynq/$$BOARD; \
> >>>>> +             if [ "$$HANDOFF_PATH" ]; then \
> >>>>> +                     echo "[INFO] Using manually specified handoff=
 folder: $$HANDOFF_PATH"; \
> >>>>> +             else \
> >>>>> +                     HANDOFF_PATH=3D$$BOARD_DIR; \
> >>>>> +                     if [ ! -d "$$HANDOFF_PATH" ]; then \
> >>>>> +                             exit 0; \
> >>>>> +                     fi; \
> >>>>> +                     echo "[INFO] Try auto-detected handoff XSA: $=
$HANDOFF_PATH"; \
> >>>>> +             fi; \
> >>>>> +             TEMP_DIR=3D$$(mktemp -dp "$$BOARD_DIR/"); \
> >>>>> +             trap 'rm -rf "$$TEMP_DIR"' EXIT; \
> >>>>> +             XSA_FILE=3D$$(ls $(srctree)/"$$HANDOFF_PATH"/*.xsa 2>=
/dev/null | head -n 1); \
> >>>>> +             if [ -z "$$XSA_FILE" ]; then \
> >>>>> +                     exit 0; \
> >>>>> +             fi; \
> >>>>> +             echo "[INFO] XSA: $${XSA_FILE##*/}"; \
> >>>>> +             unzip -q -o "$$XSA_FILE" ps7_init_gpl.c -d "$$TEMP_DI=
R/"; \
> >>>>> +             if [ ! -f "$$TEMP_DIR/ps7_init_gpl.c" ]; then \
> >>>>> +                     echo "[WARM] XSA unzip unsuccessful."; \
> >>>>> +                     exit 0; \
> >>>>> +             fi; \
> >>>>> +             if [ "$${HANDOFF_KEEP:-0}" !=3D "0" ]; then \
> >>>>> +                     echo "[INFO] Preserving old GPL files..."; \
> >>>>> +                     TIMESTAMP=3D$$(date +%Y%m%d_%H%M%S); \
> >>>>> +                     for f in "$$BOARD_DIR"/*.c; do \
> >>>>> +                             [ -e "$$f" ] || continue; \
> >>>>> +                             echo "[INFO] $$f -> $${f%.c}.c.handof=
f_backup.$$TIMESTAMP"; \
> >>>>> +                             mv "$$f" "$${f%.c}.c.handoff_backup.$=
$TIMESTAMP"; \
> >>>>> +                     done; \
> >>>>> +             else \
> >>>>> +                     echo "[INFO] Clean old GPL files..."; \
> >>>>> +                     if ls "$$BOARD_DIR"/*.c >/dev/null 2>&1; then=
 \
> >>>>> +                             rm "$$BOARD_DIR"/*.c; \
> >>>>> +                             echo "[INFO] Removed old GPL file..."=
; \
> >>>>> +                     fi; \
> >>>>> +             fi; \
> >>>>> +             sed -i 's|#include "ps7_init_gpl.h"|#include <asm/arc=
h/ps7_init_gpl.h>|g' "$$TEMP_DIR/ps7_init_gpl.c"; \
> >>>>> +             echo "[INFO] Masking GPL unused functions..."; \
> >>>>> +             FUNC_NAME=3D"ps7_config(unsigned"; \
> >>>>> +             $(call COMMENT_C_FUNC,$$FUNC_NAME,$$TEMP_DIR/ps7_init=
_gpl.c); \
> >>>>> +             sed -i 's/^ps7_debug(/ps7_debug(void/g' "$$TEMP_DIR/p=
s7_init_gpl.c"; \
> >>>>> +             sed -i 's/^ps7_post_config(/ps7_post_config(void/g' "=
$$TEMP_DIR/ps7_init_gpl.c"; \
> >>>>> +             sed -i 's/^ps7_init(/ps7_init(void/g' "$$TEMP_DIR/ps7=
_init_gpl.c"; \
> >>>>> +             sed -i "/For delay calculation using global timer/,\$=
$d" "$$TEMP_DIR/ps7_init_gpl.c"; \
> >>>>> +             sed -i "/int\nps7_config/,\$$d" "$$TEMP_DIR/ps7_init_=
gpl.c"; \
> >>>>> +             mv "$$TEMP_DIR"/*.c "$$BOARD_DIR"; \
> >>>>> +             echo "[INFO] Moved new GPL file.";
> >>>>
> >>>>
> >>>
> >>>> I am not convinced that this is good workflow which should be wired =
via
> >>>> config.mk. XSA is not changing and it is pretty much preparation ste=
p. Obviously
> >>>> if you develop new board it is changing more but then it settle down=
.
> >>>
> >>> I have a different experience or maybe (maybe) misunderstanding.
> >>> XSA is bound to the PS setup where the AXI master slave
> >>> high-performance could be changed accordingly.
> >>> Based on such even the same board with different user and application
> >>> would undergo a PS reconfiguration on bits and flags.
> >>
> >> yes/no. It really depends what you are doing. Definitely you can have =
almost
> >> unlimited amount of different configurations working on single board.
> >>
> >> But Xilinx has also drivers which are able to change/update PS/PL inte=
rface via
> >> SW without really a need to change ps7 init.
> >>> Based on such a background Board X will never use the same XSA from
> >>> first place even if it finishes development on party A.
> >>> Then party B, C, D, E etc have its own design but the same model dev =
board etc.
> >>> Remember this is socfpga not soc only so the fpga is what will change
> >>> and of course argue may say that leaving AXI channel on is not
> >>> harmful.
> >>> However, a clean and proper system should always set up the required
> >>> resources and turn off those which are not needed.
> >>>
> >>> So this said agree and disagree happens.
> >>
> >> You have initial configuration which should work out of box. If you st=
art to
> >> change things in design tool you can use existing prepared structure o=
r create
> >> own folders and do things there.
> >> I never had a need to allow users to blindly download/use XSA and buil=
d SPL
> >> and hope that it will just work.
> >
> > Hold your horses and I am not trying to force anyone to pass the patch
> > or feel this is what it is.
> > I am just opening this patch so the idea or build can be more easy for
> > users on mainstream u-boot.
> >
> > LSS: My goal or idea here is make u-boot more generic not Xilinx own it=
 or AMD.
> > Anyone with a basic build can use u-boot not bound to the Xilinx
> > ecosystem only aka the petalinux flow.
>
> There is no reason to argue with petalinux. That has been obsolete for so=
me
> time. Currently AMD switched to EDF flow.
>
> And not bring up XSA here is making U-Boot generic bootloader without any
> connection to Xilinx tools. You can write your low level config by hand, =
you can
> use tcl for config, etc. You can write DT by hand.
>
> > And interestingly petalinux itself always required the user to create
> > a project from XSA first then cont'd customization.
> > So I am also wondering why the story ends on petalinux but not generic =
u-boot.
> > This is why I set up this batch like other FPGA+SOC brands.
>
> XSA itself as you know is just archive created by Vivado.
>
> > Remember we are not having a debate here but trying to find a better
> > flow for users on customization and using u-boot.
> > As a contributor or modulator/maintainer we are not supposed to
> > restrict users build by having somehow a default setup.
>
> And I am not doing it. Feel free to rewrite whatever existing file you li=
ke
> by hand. Or create a folder with your own board.

I am okay with that.
However simply pushing all non u-boot based scripts to the tool is even wor=
se.

>
> > Meantime the default setup can be a template for guidance but
> > customization is still a priority and config.mk is what's built for.
> >
> > I think my comments concluded here and if it is still not what the
> > maintainer feels it should be I am willing to turn this down and pass
> > on.
> > Where the patch history aka mailing will be kept and further-wise it
> > can be reference or reuse somehow.
> Extracting two files from zip and copying to expected folder is only one =
step.
> (And coding style of that files is horrible too).
> You likely need also different DT, bitstream handling, etc.

I would like to correct this DT itself is board based + user config
requirement under u-boot phase.
Which means it requires a template and under the prepare phase users
manually configurations.
This phase user may also have predefined USB or other i2c SPI devices
that require manually configuring.
So there is no possible automation in these bases !
Meantime if early bitstream configuration is required boot.scr would
also be required under the u-boot phase not SPL.
So as such the bitstream handoff also requires the user to place under
FAT which all these are not placed under the u-boot trunk but a
partition media.
As such your arguments have failed completely.
xxx.bit ->FAT / NOR FLASH
boot.scr ->FAT / NOR FLASH or even without boot.scr but env
Both boot.bin and u-boot.img as well must be packed by user or a tool
in u-boot yet this still requests the user to define the media sd
card.
When coming to QSPI-Flash this even requires an on board transfer /
programmer to bridge which even not what u-boot should handle.

At the end u-boot only requires 1 file from XSA to set up the proper
system like DDR2/DDR3 osc freq. BUSs etc

I am terribly sorry to hear that the flexibility is not available to
all u-boot users on ZYNQ 7000.
I am also 100% not convinced how generic it is possible on current
"ps7_init_gpl.c" when dual MMC or ULPI or ETH is restricted on limited
MIO when different setup for ZYNQ7000 series.
However I am still okay that maintainer biases =3D]
While it is well known, maintainers had the highest rights to pass or
hold patches and sometime it may not require any reasoning =3D]

Thanks,
Brian

>
> I am not convinced that we should turn U-Boot to be tool which automate a=
ll
> these steps. U-Boot is only bootloader.
>
> Thanks,
> Michal
>
>
