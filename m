Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A22D606A32A
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 11:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WV4K+GfH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mmDbkx67
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 11F0D606DB;
	Mon, 30 Nov 2026 11:11:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4CpDt16UHh78; Mon, 30 Nov 2026 11:11:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EE022606C9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796037114;
	b=dF0hajq7e8V7bkqLJuoR9aO7JiCP3yd3TPaqVqy63I+ILPv/jhPTMUZy88ZFR3nUBn7L
	 f74C1RbiUl1TE12PFmdL1o++q6rlHnariJuDLXTXomqwELekTG9Y5JV5/ow8sw724T7ex
	 8SAYinRGWHNyyz+5P5kyZvQvrA8tYNthgWb/LEJR8JkhpsIFkXwKeT5HT0Zkoupfx63fl
	 4ORYkBOoiFCf6g1PVtxBLmUCPK88QDciFjprz6rq1XL+7ZD2GpS6nGSZFNhi76GbJ57He
	 T4gBbTWmPA18tFDJPhuBFUm0NNL6upQ6Lrm3LCXQUQqvq7CipbXebBHBq2e1Rg/gwbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796037114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9QvqiSiG74kwDdtydF3D1MdCOGO15qoTv8NtA2VFr/A=;
	b=b3tvP0RZHQnyco3MToRY6DB46TPoV97SDSvWont2xyu6Tdffdi5FSBtWCwqb/mus/nCJ
	 aKHMdwgoC78AmcpGQ3RqaUCFX1KeZ61t2PTozGleWqulN3bdPmubHVld2P1TRh1XobvGN
	 HvaxfvX+uu8xv8OsrzMVqBoLKISPtEccIrJhKrcTlLkAzuWXpPyUciRAR5sPXepNMDcsz
	 UYxmAVsX/V4yMGM/hYt7c5AWG4x2v1gPVUhApdqhsaa5CLgAqWmG7JBEKxRiXTgPHlGVD
	 fkbz7MFT0AEHxnXcl6PFFVd2w05cM3pSCH+kUc3CHGfxvbZHcL7leSBWnz2z3W+o8Mw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796037114;
	bh=9QvqiSiG74kwDdtydF3D1MdCOGO15qoTv8NtA2VFr/A=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WV4K+GfHEolDKNvGiFdI1UfeaH7w2FfrzzNRCp7OO8TSdSZ/DEwv3OpiDzogquy96
	 bdJd+irNcssNtiTq8hqE4+7fETO7xduA9/JuOLDjE+h42VdWlEXAXe6EYj7b5FSLl7
	 s7hwPN10fjdW3TMFxoM52yXGDvVO+SJu+rCXA+qJayadZXbmiv7dGmsPRTjB9d+++2
	 fnUMiFrba0HJm8d0aIY6baRdtciu/Yi66+mrlo/2EdGsIEepC4gZLhukLSMSqn/JpR
	 EUSY54Zs4mULYFnThkVsyhX/N9K2TekSOcWTUU7Z1/qx/vxSqfcvoVQQPvi66C8ZKP
	 C1fkIv2v9N9iA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EE022606C9;
	Mon, 30 Nov 2026 11:11:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2709C472
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:11:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0CDD780D66
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:11:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RY4Bzff-TQWE for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 11:11:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E015B80D13
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=mmDbkx67
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E015B80D13
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:11:50 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71ad099391dso4816677eaf.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 03:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796037109; x=1796641909;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9QvqiSiG74kwDdtydF3D1MdCOGO15qoTv8NtA2VFr/A=;
 b=mmDbkx67tsugcxVY7wT0eR9eJ4tM9KBm/yvz0JMERNgwpJ53UEf8j7ktVa824FjodN
 JV+VbLpyqxdmA7CHeqZrsLslIvRdmqHiJnQrQOpqzYuHWV5vvKmpBqtAI0qaBUKSss2b
 ZQ/r/w/9EER39V6yC+yefuQCQM6CJF2K+gruFBJR1V8cae01P5OA236CdjKc7AesddB5
 o9lotASXUM5s8tSnK4+KpYdMZNMCyDaNyzQdnsHA+NHcHM1Q7KMnJvHozITla6UmJ0Fm
 c0dqcZ3QlvA6PpiWT4fktyr2bGgo1pMiVN6n9pO8W8SWHWhYvTZm5wV8HmhXZUdy7PJ7
 z6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796037109; x=1796641909;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9QvqiSiG74kwDdtydF3D1MdCOGO15qoTv8NtA2VFr/A=;
 b=qIn0zANDOE9PxqU7ZT3C++mG8v4kZK9w/3EDHNkuwcE6Z1HXdyUHJvjJlAuqF8ELl/
 1wVbLfYWOu24AHR0KOG5BDD/RLCLPW/YnTiTcpCfwGyr6nN3DxLweM9iuJdh/eztuug3
 vAtZzYvIbMMe0ItMDBTpLxzZWBUeC56eb/SYp4DXzwAIR3gN+Cpu2d8hLjEcDDhMEVRj
 vEkVGecuoRSN3dKNTQ+Z+p5aoicjgUx+Q6fTkQW5oOIUL5LZMieO2qZSmO9FeEJQUe0k
 W8A+xOF5nIjT7Ka6G9i1yUNLvJWZkcCrw/vmiBKg1C1ODKXGfwFvPiV/kegXsBnXwTKn
 a7Gg==
X-Forwarded-Encrypted: i=1;
 AL+hErFaAnHQXK2etn19UTfy1vG98V928MdqAgIhZWFQ3MP9TQI6rBCBgNhA0tMoonjf9l/STt71euc=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+T5nAsmfFUKymMcL+tlEUeqwdWxKySb3iYnKPrhpWpQM+vQdiE
 vbKcWA8Sy4+Ma0QJekyc7xE7hNp6621CRHn58AL3XOtw1ACDT0qu9+Vs7n+oeVutUdYsPAmo8CW
 GYw7Cd+6zDe/AJIXfokw5wlxJMHU/wEM=
X-Gm-Gg: AZFdTZdWhlFu7o8WY+Ik3erKwwRVkwV272+4nXm6axnSbJRyCpMh2EM3RaghXiLymhq
 E2hQUXgiSiP25bkebYbEgFCzHz6ZQTJC01wvNab66+Yw84pxDBndfkM5pVsrUFlifTLok/Fzcq5
 306Jm1zR8WFJ/OtcwdwgHpAhYdHrsBXm+FR8hxqrwdzg1EdQYA2RE2RKShDa5eoUdnK0KiFcPsJ
 7re7rvwHn3QWDnfq/+8b9pTZVfsGHYcYUAdQrKwa584AUd04lkVU7Yt1KYU8oEj/VQNOx3E6esA
 NEHzYbPyWjuaPJ6SAJRI8X8jTa+i6d2DKxJETJ1xRj4KSZaFuCFWrLXqd6++uoO93o9mNPPjxUS
 OMqV53K6KIMlXJMVo/0UiKcTVWkgZ1alsxLfmOxw=
X-Received: by 2002:a05:6820:5709:20b0:6dc:8f59:6ba7 with SMTP id
 006d021491bc7-71b39574c34mr18651152eaf.73.1796037109551; Mon, 30 Nov 2026
 03:11:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
In-Reply-To: <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
From: Sune Brian <briansune@gmail.com>
Date: Mon, 30 Nov 2026 19:11:37 +0800
X-Gm-Features: Aa3M54o_PeCUM5bNYtzQpt2ke_obftu8iWxYmmYitDJNFcoZaTKIa-wSowv_fFo
Message-ID: <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Michal Simek <michal.simek@amd.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 u-boot@lists.u-boot-project.org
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

On Mon, Nov 30, 2026 at 4:03=E2=80=AFPM Michal Simek <michal.simek@amd.com>=
 wrote:
>
>
>
> On 11/12/26 07:17, Brian Sune wrote:
> > Adds XSA handoff for ZYNQ core modifications.
> >
> > User now can place XSA file next to the board folder where auto
> > generated from Vivado build flow.
> >
> > Signed-off-by: Brian Sune <briansune@gmail.com>
> >
> > Changes for v2:
> > - Add HANDOFF_EXEC gate script run or not
> > ---
> >   arch/arm/mach-zynq/config.mk | 108 ++++++++++++++++++++++++++++++++++=
+
> >   1 file changed, 108 insertions(+)
> >   create mode 100644 arch/arm/mach-zynq/config.mk
> >
> > diff --git a/arch/arm/mach-zynq/config.mk b/arch/arm/mach-zynq/config.m=
k
> > new file mode 100644
> > index 00000000000..126369b3792
> > --- /dev/null
> > +++ b/arch/arm/mach-zynq/config.mk
> > @@ -0,0 +1,108 @@
> > +# SPDX-License-Identifier: GPL-2.0+
> > +#
> > +# Brian Sune <briansune@gmail.com>
> > +#
> > +# HANDOFF_EXEC
> > +# ------------
> > +# Unset      - skip handoff XSA preparation.
> > +# Set        - HANDOFF_EXEC=3D , skip handoff update operation.
> > +#      HANDOFF_EXEC=3D0, skip handoff update operation.
> > +#      HANDOFF_EXEC=3D1, do handoff update operation.
> > +#
> > +# HANDOFF_PATH
> > +# ------------
> > +# Unset - Board path where ###.xsa locates and "ps7_init_gpl.c" should=
 be placed.
> > +# Set   - Custom path points to "###.xsa" file.
> > +#
> > +# HANDOFF_KEEP
> > +# ------------
> > +# Unset      - Clean ps7_init_gpl files.
> > +# Set        - HANDOFF_KEEP=3D , Clean ps7_init_gpl files.
> > +#      HANDOFF_KEEP=3D0, Clean ps7_init_gpl files.
> > +#      HANDOFF_KEEP=3D1, Backup header files and rename to "ps7_init_g=
pl.c.handoff_backup.<timestamp>".
> > +#
> > +# Version Log
> > +# -----------
> > +# Date - 2026/11
> > +# 1.0.0 - Initial Release XSA handoff for custom boards and existing b=
oards
> > +# 1.0.1 - Add HANDOFF_EXEC to gate: immediately escape on HANDOFF_EXEC=
 =3D/=3D 1
> > +#
> > +
> > +ifeq ($(CONFIG_ARCH_ZYNQ),y)
> > +ifeq ($(HANDOFF_EXEC),1)
> > +archprepare: zynq_handoff_prepare
> > +endif
> > +endif
> > +
> > +define COMMENT_C_FUNC
> > +     FILE_PATH=3D"$(2)"; \
> > +     TEXT_MATCH=3D$$(printf '%s' "$(1)" | sed 's/(/\\(/g'); \
> > +     C_FUNC_HEAD=3D$$(awk "/$$TEXT_MATCH/ {{print NR; exit}}" "$$FILE_=
PATH"); \
> > +     if [ -n "$$C_FUNC_HEAD" ]; then \
> > +             C_FUNC_HEAD=3D$$((C_FUNC_HEAD - 1)); \
> > +             C_FUNC_TAIL=3D$$(awk -v start=3D"$$C_FUNC_HEAD" '/^\}/ {i=
f (NR > start) {print NR; exit}}' "$$FILE_PATH"); \
> > +     fi; \
> > +     if [ -n "$$C_FUNC_HEAD" ] && [ -n "$$C_FUNC_TAIL" ]; then \
> > +             sed -i "$$C_FUNC_HEAD,$$C_FUNC_TAIL s/^/\/\//" "$$FILE_PA=
TH"; \
> > +             echo "[INFO] Commented out lines $$C_FUNC_HEAD and $$C_FU=
NC_TAIL."; \
> > +     fi
> > +endef
> > +
> > +zynq_handoff_prepare:
> > +     @set -- $$(awk -F'"' ' \
> > +             /^CONFIG_SYS_VENDOR=3D/ {v=3D$$2} \
> > +             /^CONFIG_DEFAULT_DEVICE_TREE=3D/ {b=3D$$2} \
> > +             END {print v, b}' .config); \
> > +             VENDOR=3D$$1; \
> > +             BOARD=3D$$2; \
> > +             if [ -z "$$VENDOR" ] || [ -z "$$BOARD" ]; then \
> > +                     exit 0; \
> > +             fi; \
> > +             BOARD_DIR=3D$(srctree)/board/$$VENDOR/zynq/$$BOARD; \
> > +             if [ "$$HANDOFF_PATH" ]; then \
> > +                     echo "[INFO] Using manually specified handoff fol=
der: $$HANDOFF_PATH"; \
> > +             else \
> > +                     HANDOFF_PATH=3D$$BOARD_DIR; \
> > +                     if [ ! -d "$$HANDOFF_PATH" ]; then \
> > +                             exit 0; \
> > +                     fi; \
> > +                     echo "[INFO] Try auto-detected handoff XSA: $$HAN=
DOFF_PATH"; \
> > +             fi; \
> > +             TEMP_DIR=3D$$(mktemp -dp "$$BOARD_DIR/"); \
> > +             trap 'rm -rf "$$TEMP_DIR"' EXIT; \
> > +             XSA_FILE=3D$$(ls $(srctree)/"$$HANDOFF_PATH"/*.xsa 2>/dev=
/null | head -n 1); \
> > +             if [ -z "$$XSA_FILE" ]; then \
> > +                     exit 0; \
> > +             fi; \
> > +             echo "[INFO] XSA: $${XSA_FILE##*/}"; \
> > +             unzip -q -o "$$XSA_FILE" ps7_init_gpl.c -d "$$TEMP_DIR/";=
 \
> > +             if [ ! -f "$$TEMP_DIR/ps7_init_gpl.c" ]; then \
> > +                     echo "[WARM] XSA unzip unsuccessful."; \
> > +                     exit 0; \
> > +             fi; \
> > +             if [ "$${HANDOFF_KEEP:-0}" !=3D "0" ]; then \
> > +                     echo "[INFO] Preserving old GPL files..."; \
> > +                     TIMESTAMP=3D$$(date +%Y%m%d_%H%M%S); \
> > +                     for f in "$$BOARD_DIR"/*.c; do \
> > +                             [ -e "$$f" ] || continue; \
> > +                             echo "[INFO] $$f -> $${f%.c}.c.handoff_ba=
ckup.$$TIMESTAMP"; \
> > +                             mv "$$f" "$${f%.c}.c.handoff_backup.$$TIM=
ESTAMP"; \
> > +                     done; \
> > +             else \
> > +                     echo "[INFO] Clean old GPL files..."; \
> > +                     if ls "$$BOARD_DIR"/*.c >/dev/null 2>&1; then \
> > +                             rm "$$BOARD_DIR"/*.c; \
> > +                             echo "[INFO] Removed old GPL file..."; \
> > +                     fi; \
> > +             fi; \
> > +             sed -i 's|#include "ps7_init_gpl.h"|#include <asm/arch/ps=
7_init_gpl.h>|g' "$$TEMP_DIR/ps7_init_gpl.c"; \
> > +             echo "[INFO] Masking GPL unused functions..."; \
> > +             FUNC_NAME=3D"ps7_config(unsigned"; \
> > +             $(call COMMENT_C_FUNC,$$FUNC_NAME,$$TEMP_DIR/ps7_init_gpl=
.c); \
> > +             sed -i 's/^ps7_debug(/ps7_debug(void/g' "$$TEMP_DIR/ps7_i=
nit_gpl.c"; \
> > +             sed -i 's/^ps7_post_config(/ps7_post_config(void/g' "$$TE=
MP_DIR/ps7_init_gpl.c"; \
> > +             sed -i 's/^ps7_init(/ps7_init(void/g' "$$TEMP_DIR/ps7_ini=
t_gpl.c"; \
> > +             sed -i "/For delay calculation using global timer/,\$$d" =
"$$TEMP_DIR/ps7_init_gpl.c"; \
> > +             sed -i "/int\nps7_config/,\$$d" "$$TEMP_DIR/ps7_init_gpl.=
c"; \
> > +             mv "$$TEMP_DIR"/*.c "$$BOARD_DIR"; \
> > +             echo "[INFO] Moved new GPL file.";
>
>

> I am not convinced that this is good workflow which should be wired via
> config.mk. XSA is not changing and it is pretty much preparation step. Ob=
viously
> if you develop new board it is changing more but then it settle down.

I have a different experience or maybe (maybe) misunderstanding.
XSA is bound to the PS setup where the AXI master slave
high-performance could be changed accordingly.
Based on such even the same board with different user and application
would undergo a PS reconfiguration on bits and flags.

Based on such a background Board X will never use the same XSA from
first place even if it finishes development on party A.
Then party B, C, D, E etc have its own design but the same model dev board =
etc.
Remember this is socfpga not soc only so the fpga is what will change
and of course argue may say that leaving AXI channel on is not
harmful.
However, a clean and proper system should always set up the required
resources and turn off those which are not needed.

So this said agree and disagree happens.

>
> I think it can be nice script placed to
> https://git.u-boot-project.org/u-boot/u-boot-extras/
> as your workflow patch which you want to share with others.
>

I think tools are global space and not board specific areas for u-boot
and as mentioned the XSA handoff itself will always require the same
board
but different designs and users.

> I can't see any issue if you want to place ps7 cleanup script only to too=
ls folder.
>
> I also don't have a problem if you update Zynq documentation to describe =
this
> preparation step better.

Placing it in a tool and completely removing the flow of .mk
completely breaks my original idea on how soc-fpga should prepare the
u-boot.

Meantime I fully respect the comment you made but I still disagree
with the tool placement point.
Which it is sad to say

Thanks,
Brian

>
> Thanks,
> Michal
>
