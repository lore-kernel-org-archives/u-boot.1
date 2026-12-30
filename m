Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87BA606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 15:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cOr9aiWJ;
	dkim=pass (1024-bit key, unprotected) header.d=stepfun.com header.i=@stepfun.com header.a=rsa-sha256 header.s=feishu2401291358 header.b=tlXy1zB+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 23CC280B3C;
	Wed, 30 Dec 2026 15:16:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b12msONHPs8D; Wed, 30 Dec 2026 15:16:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1969580B1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798643784;
	b=LK9nTSBB7Wb34vDH81Vh2CCf8dvMXPhCeVxpYrP9WFNXRONg9XKuNJ/Fw/Q8m9dn8cpm
	 8200qH93L2Y9QB2WLe/M79J5TEbSNj9g00oXWyK5cWHwMynuIInecylzNwDoyuG0iHl0S
	 bBBQgpmrCzMCH2YBTRN3meIvH/UkPc4qo/b1bP+wetoQ8oE5gZC45iM3HsoCgLcN8AiEE
	 k9HBuHjbVjiGL1YLrJEZKJVq0M2gHTpxmzglku2pIlEoGErUMI0xljXY7+JKnVotRsXY8
	 CB5l0Qgjqfebmuo5lOMI595uS4aqSVSkRGrfWR6zz10WLBWZDmco3xxZDhrZLAMTFiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798643784;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Date:Message-Id:To:X-Lms-Return-Path:Cc:Subject:From:
	 Mime-Version:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2H/+65RY0Q4sILmwM8RU0jkQ8bYxsJtDf/x9AhJNjWI=;
	b=aL4nPX3AGyO91neDMRapM/S+IVx3PWxV4B7aMyXvXpLJbfFsSQX9gpQ6uO0a22B96I8Y
	 e9v3CB7QcU/x4SgOiWCfB2Oi300WodacvezkOZ54odqQ+L5+dTVvSijQ9dAqltYsIR33K
	 U3/ZVTNc4xP+TXw9RDF/QEl8hr1p65i0vPzktSB11SIIVypniPoojiGcb/x0D1fIyH7Yn
	 b27E2ocvdlCoM4iw/Skkb44c/C4ABuHe/2ZTlqZ4yfg4Ahx/EYd7+cS6zZCFYxMfAOxKw
	 K5qTYeG+T4K5D4gtFDq0/tKOoKrJQgZb4ySESU85aBMxdCq2sdI2/qBolH7iBxzNSXw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798643784;
	bh=2H/+65RY0Q4sILmwM8RU0jkQ8bYxsJtDf/x9AhJNjWI=;
	h=Date:To:Cc:Subject:From:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cOr9aiWJK16NlrIbTJR/j4tYjU7k0mHY2JbSLIO8Aapi5M9t0rHLttbpGLW3ki9Ri
	 ta5Xv0bmCgGJnzcC0OKy44XaVnIhvH6czhKBynM2pG4IdJtb7sKb4cm49jaY6O8/cl
	 6ah2f2BzEz6HX+g0I2w2W4R07IlrLTIQ6yNfXv7iJl1smt3PVK16oECzk0rFpdFoqL
	 Kmg7iy2tHus9htuGlPeWCZs4WeaMGFCyl2mxVxKSqq8KZcY7kKoKP5q7dYFrzwX5nS
	 4rwp2X2jXYXiT5BHO5h+g0vw1XO0sAckxHBKqtBGIot/G/uacv/bDwooO4SpVo4lSP
	 nFtXrAsQ4lc9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1969580B1B;
	Wed, 30 Dec 2026 15:16:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BFBD91C
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:43:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2EEAB606BF
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:43:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WK-bTnSYiEpn for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 14:43:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3428D60678
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=209.127.231.54
X-Greylist: delayed 133 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 30 Dec 2026 14:43:36 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=stepfun.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=stepfun.com header.i=@stepfun.com header.a=rsa-sha256
 header.s=feishu2401291358 header.b=tlXy1zB+
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.127.231.54;
 helo=va-2-54.ptr.blmpb.com; envelope-from=i-liutong@stepfun.com;
 receiver=<UNKNOWN> 
Received: from va-2-54.ptr.blmpb.com (va-2-54.ptr.blmpb.com [209.127.231.54])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3428D60678
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2401291358; d=stepfun.com; t=1798641807; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=2H/+65RY0Q4sILmwM8RU0jkQ8bYxsJtDf/x9AhJNjWI=;
 b=tlXy1zB+ztRyQWk/6JnaiDxbHGaPS7R+F3Vfc7OjF27AcdLM/XASvlQYNVfiDJ7/7L/HW9
 NXe6NpMUY4uoqxo6bm1uZayTmY94NfSl0/YdEQDzRrbQb2KGZ9Ao388hiSyQDupUhG3sOB
 mHcvcZiGU3h+9Xxcf6vv3/3M5t0Nwqc=
Date: Wed, 30 Dec 2026 22:43:25 +0800
Message-Id: <d30a3c6917e60a476bf9362206fc937249eb1afc.00e285e1.53d4.4a29.92e1.88c957d53333@feishu.cn>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
X-Lms-Return-Path: <lba+16b35188d+7fce9b+lists.u-boot-project.org+i-liutong@stepfun.com>
Cc: "Tom Rini" <trini@konsulko.com>, 
 =?utf-8?q?=E5=88=98=E9=80=9A?= <i-liutong@stepfun.com>, 
 "Chengxi Chen" <mrrtcl@qq.com>
Subject: spl: fit: unverified fdt_totalsize fallback overwrites SPL memory
 (security)
From: =?utf-8?q?=E5=88=98=E9=80=9A?= <i-liutong@stepfun.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/alternative;
 boundary=7f1ef73f9135d7fb2b1532e3c65ad82675aca4cb53cdc524e648985e4f37
X-Mailman-Approved-At: Wed, 30 Dec 2026 15:16:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--7f1ef73f9135d7fb2b1532e3c65ad82675aca4cb53cdc524e648985e4f37
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hello,

We are writing to report a security vulnerability we found in the SPL FIT l=
oading path that results in attacker code execution in SPL before any signa=
ture verification.

Summary

spl_simple_fit_read() takes the FIT size from the unverified FIT header fdt=
_totalsize (only =3D=3D 0 is rejected today). A 16 MiB padded FIT (a validl=
y signed FIT whose signed configuration/image nodes are unchanged, with onl=
y the header fdt_totalsize forged to 0x01000000) fails the SPL malloc; the =
weak fallback spl_get_load_buffer() returns CONFIG_TEXT_BASE and info->read=
() copies all 16 MiB before FIT parsing or signature verification. In SPL l=
ayouts where that region overlaps the stack (our ARM64 QEMU test setup) thi=
s is pre-verification code execution: the exploit takes control before any =
signature-verification output, while the same signed, unpadded FIT boots no=
rmally in the control run. Introduced with the SPL FIT loader f1dcee59a2a (=
v2016.05); the malloc-failure fallback path since 03f1f78a9b4 (v2021.04). S=
till present on origin/next 1f8da958b8a (2026-12-29).

Threat model: the attacker controls only the boot medium (a malicious FIT i=
mage); SPL FIT signature verification is fully enabled (SPL_FIT_SIGNATURE, =
SPL_FIT_REQUIRE_CONFIG_SIGS, SPL_FIT_FULL_CHECK, SPL_RSA, SPL_RSA_VERIFY, O=
F_LIBFDT_ASSUME_MASK=3D0x0).

Affected code / versions

- common/spl/spl_fit.c spl_simple_fit_read() -- size =3D fdt_totalsize(fit_=
header) is taken from the unverified FIT header; only =3D=3D 0 is rejected =
(7b4a7703378); there is no upper bound (introduced with the SPL FIT loader,=
 f1dcee59a2a, v2016.05). This is the root cause.
- board_spl_fit_buffer_addr() weak default -- a malloc_cache_aligned() fail=
ure falls back to spl_get_load_buffer(0, size) -> CONFIG_TEXT_BASE (03f1f78=
a9b4, v2021.04).
- common/spl/spl.c spl_get_load_buffer() weak default returns map_sysmem(CO=
NFIG_TEXT_BASE + offset, 0).
- Status: unfixed on origin/next 1f8da958b8a (7b4a7703378 only added the =
=3D=3D 0 rejection and the short-read check; a complete, padded file with a=
 forged large fdt_totalsize still passes both).

Root cause chain

=C2=A0=C2=A0=C2=A0 SPL boots a FIT from the boot medium (BOOT_DEVICE_RAM te=
st setup:
=C2=A0=C2=A0=C2=A0 the FIT is placed at CONFIG_SPL_LOAD_FIT_ADDRESS)
=C2=A0=C2=A0 =C2=A0=C2=A0 spl_simple_fit_read():
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 size =3D fdt_totalsize(fit_header) =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // attacker-controlled, unverified, unbou=
nded
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 board_spl_fit_buffer_addr(size, size, 1)
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 malloc_cache_aligned(size) =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // SPL heap too small for 1=
6 MiB -> fails
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 pr_err("Could not get FIT buffer of=
 %lu bytes")
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 buf =3D spl_get_load_buffer(0, size=
) =C2=A0 =C2=A0 =C2=A0 =C2=A0 // -> CONFIG_TEXT_BASE (0x42000000)
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 info->read(info, 0, size, buf) =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 // memmove of the full 16 MiB
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // the fallback window [0x42000000,0x=
43000000) covers the
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // active SPL stack (initial SP=3D0x4=
3000000, grows down) and
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // live data, all overwritten
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // BEFORE spl_simple_fit_parse()/fit_=
config_verify()

With the return-address spray in the tail of the 16 MiB blob, ret after the=
 read jumps to attacker shellcode; the exploit initializes the PL011 UART a=
nd prints a marker (semihosting exit), with no signature-verification outpu=
t -- the code executes before fit_config_verify() runs. The control run of =
the same signed, unpadded FIT shows the full chain: sha256,rsa2048:dev+ OK =
and the successful boot.

Impact

Pre-verification code execution in SPL on ARM64 (QEMU virt test setup: SPL =
at 0x41000000, CONFIG_TEXT_BASE=3D0x42000000; the 16 MiB fallback window [0=
x42000000,0x43000000) exactly covers the active SPL stack and live data). T=
he generic path (spl_simple_fit_read() plus the weak board_spl_fit_buffer_a=
ddr()/spl_get_load_buffer() defaults) is built for all boards using CONFIG_=
SPL_LOAD_FIT -- 88 upstream defconfigs enable SPL_FIT_SIGNATURE, including =
many Rockchip-based boards (NanoPi R2S/R5S/R6S, OrangePi 5, Radxa ROCK 5B, =
ODROID-M1/M2, Khadas Edge2, Anbernic handhelds, QNAP TS-433, ...), Intel So=
CFPGA Agilex/Stratix10, and ASPEED AST2600. The CONFIG_TEXT_BASE malloc-fai=
lure fallback applies where the weak defaults are used; boards may override=
 these functions (e.g. i.MX<http://i.MX>=C2=A0overrides board_spl_fit_buffe=
r_addr(), AST2600 overrides spl_get_load_buffer() to return CONFIG_SYS_LOAD=
_ADDR), so exploitability is board-layout-specific. In the firmware samples=
 we audited (OpenWrt NanoPi R5S etc.) we did not observe an enforced SPL re=
quired-config-signature policy (a limited sample, not a survey), so the str=
ict bypass is latent there.

Suggested fix

- Bound fdt_totalsize by the capacity of the buffer the FIT will be read in=
to (e.g. a board-sized CONFIG_SPL_FIT_MAX_SIZE) before allocating/reading; =
note that CONFIG_SPL_FIT_SIGNATURE_MAX_SIZE defaults to 0x10000000, which w=
ould not block this 16 MiB case.
- Do not blindly fall back to CONFIG_TEXT_BASE when the malloc fails: the f=
allback buffer capacity must be validated before info->read() copies size b=
ytes into it.

Exploit availability

We have a working, end-to-end-verified exploit for this bug, on a test SPL =
built from a tree at the pinned commit 1f8da958b8a with only test-harness c=
hanges (no vulnerability fixes); an independent rebuild of the same tree re=
produces the identical binary (sha256 33b363d9cd0d42874e0d5163f378282787092=
4b4060963c02468b6c40681971e). Since this mail is going to the public mailin=
g list, we are not including the exploit material in it for now: for ethica=
l considerations we do not publish working exploits for unfixed bugs ahead =
of the fixes, and we plan to publish the full material once a fix is merged=
. In the meantime, if any maintainer would like to verify or review it, we =
are happy to provide it privately.

Thanks,
Chengxi Chen, Tong Liu from StepFun
---------------------------------------------------------------------------=
-----------------------------------------------------------------------=20
=E6=AD=A4=E9=82=AE=E4=BB=B6=E5=8F=8A=E5=85=B6=E9=99=84=E4=BB=B6=E4=BB=85=E4=
=BE=9B=E6=8C=87=E5=AE=9A=E7=9A=84=E6=94=B6=E4=BB=B6=E4=BA=BA=E4=BD=BF=E7=94=
=A8=EF=BC=8C=E5=8F=AF=E8=83=BD=E5=8C=85=E5=90=AB=E6=9C=AC=E5=85=AC=E5=8F=B8=
=E7=9A=84=E6=9C=BA=E5=AF=86=E6=88=96=E5=8F=97=E6=B3=95=E5=BE=8B=E4=BF=9D=E6=
=8A=A4=E7=9A=84=E4=BF=A1=E6=81=AF=E3=80=82=E6=9C=AA=E7=BB=8F=E6=8E=88=E6=9D=
=83=EF=BC=8C=E4=B8=A5=E7=A6=81=E4=BB=BB=E4=BD=95=E5=BD=A2=E5=BC=8F=E7=9A=84=
=E4=BD=BF=E7=94=A8=E3=80=81=E6=8A=AB=E9=9C=B2=E3=80=81=E5=A4=8D=E5=88=B6=E6=
=88=96=E4=BC=A0=E6=92=AD=E3=80=82=E5=A6=82=E6=82=A8=E8=AF=AF=E6=94=B6=E6=AD=
=A4=E9=82=AE=E4=BB=B6=EF=BC=8C=E8=AF=B7=E7=AB=8B=E5=8D=B3=E9=80=9A=E7=9F=A5=
=E5=8F=91=E4=BB=B6=E4=BA=BA=E5=B9=B6=E5=88=A0=E9=99=A4=E8=AF=A5=E9=82=AE=E4=
=BB=B6=E5=8F=8A=E9=99=84=E4=BB=B6=E3=80=82=E4=BB=BB=E4=BD=95=E6=9C=AA=E7=BB=
=8F=E6=8E=88=E6=9D=83=E7=9A=84=E4=BD=BF=E7=94=A8=E6=88=96=E6=8A=AB=E9=9C=B2=
=E5=8F=AF=E8=83=BD=E8=BF=9D=E5=8F=8D=E6=B3=95=E5=BE=8B=E6=88=96=E5=85=AC=E5=
=8F=B8=E4=BF=A1=E6=81=AF=E5=AE=89=E5=85=A8=E6=94=BF=E7=AD=96=E3=80=82
 This email and any attachments are intended solely for the designated reci=
pient(s) and may contain confidential or legally privileged information bel=
onging to the company. Any unauthorized use, disclosure, copying, or distri=
bution is strictly prohibited. If you have received this email in error, pl=
ease notify the sender immediately and delete it and any attachments. Unaut=
horized use or disclosure may violate laws or the company=E2=80=99s informa=
tion security policy.
--7f1ef73f9135d7fb2b1532e3c65ad82675aca4cb53cdc524e648985e4f37
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset=UTF-8

<div id=3D"editor_version_7.19.1_hg3MJKpa" style=3D"word-break:break-word;"=
><div data-zone-id=3D"0" data-line-index=3D"0" data-line=3D"true" style=3D"=
margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" s=
tyle=3D"font-size: 14px;">Hello,</div></div><div data-zone-id=3D"0" data-li=
ne-index=3D"1" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: =
4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></=
div></div><div data-zone-id=3D"0" data-line-index=3D"2" data-line=3D"true" =
style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=
=3D"auto" style=3D"font-size: 14px;">We are writing to report a security vu=
lnerability we found in the SPL FIT loading path that results in attacker c=
ode execution in SPL before any signature verification.</div></div><div dat=
a-zone-id=3D"0" data-line-index=3D"3" data-line=3D"true" style=3D"margin-to=
p: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"f=
ont-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-line-index=3D=
"4" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-h=
eight: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">Summary</div></di=
v><div data-zone-id=3D"0" data-line-index=3D"5" data-line=3D"true" style=3D=
"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" =
style=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-lin=
e-index=3D"6" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4=
px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">spl_sim=
ple_fit_read() takes the FIT size from the unverified FIT header fdt_totals=
ize (only =3D=3D 0 is rejected today). A 16 MiB padded FIT (a validly signe=
d FIT whose signed configuration/image nodes are unchanged, with only the h=
eader fdt_totalsize forged to 0x01000000) fails the SPL malloc; the weak fa=
llback spl_get_load_buffer() returns CONFIG_TEXT_BASE and info-&gt;read() c=
opies all 16 MiB before FIT parsing or signature verification. In SPL layou=
ts where that region overlaps the stack (our ARM64 QEMU test setup) this is=
 pre-verification code execution: the exploit takes control before any sign=
ature-verification output, while the same signed, unpadded FIT boots normal=
ly in the control run. Introduced with the SPL FIT loader f1dcee59a2a (v201=
6.05); the malloc-failure fallback path since 03f1f78a9b4 (v2021.04). Still=
 present on origin/next 1f8da958b8a (2026-12-29).</div></div><div data-zone=
-id=3D"0" data-line-index=3D"7" data-line=3D"true" style=3D"margin-top: 4px=
; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-si=
ze: 14px;"><br></div></div><div data-zone-id=3D"0" data-line-index=3D"8" da=
ta-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height:=
 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">Threat model: the attac=
ker controls only the boot medium (a malicious FIT image); SPL FIT signatur=
e verification is fully enabled (SPL_FIT_SIGNATURE, SPL_FIT_REQUIRE_CONFIG_=
SIGS, SPL_FIT_FULL_CHECK, SPL_RSA, SPL_RSA_VERIFY, OF_LIBFDT_ASSUME_MASK=3D=
0x0).</div></div><div data-zone-id=3D"0" data-line-index=3D"9" data-line=3D=
"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><di=
v dir=3D"auto" style=3D"font-size: 14px;"><br></div></div><div data-zone-id=
=3D"0" data-line-index=3D"10" data-line=3D"true" style=3D"margin-top: 4px; =
margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size=
: 14px;">Affected code / versions</div></div><div data-zone-id=3D"0" data-l=
ine-index=3D"11" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom=
: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br>=
</div></div><div data-zone-id=3D"0" data-line-index=3D"12" data-line=3D"tru=
e" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div di=
r=3D"auto" style=3D"font-size: 14px;">- common/spl/spl_fit.c spl_simple_fit=
_read() -- size =3D fdt_totalsize(fit_header) is taken from the unverified =
FIT header; only =3D=3D 0 is rejected (7b4a7703378); there is no upper boun=
d (introduced with the SPL FIT loader, f1dcee59a2a, v2016.05). This is the =
root cause.</div></div><div data-zone-id=3D"0" data-line-index=3D"13" data-=
line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.=
6;"><div dir=3D"auto" style=3D"font-size: 14px;">- board_spl_fit_buffer_add=
r() weak default -- a malloc_cache_aligned() failure falls back to spl_get_=
load_buffer(0, size) -&gt; CONFIG_TEXT_BASE (03f1f78a9b4, v2021.04).</div><=
/div><div data-zone-id=3D"0" data-line-index=3D"14" data-line=3D"true" styl=
e=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"au=
to" style=3D"font-size: 14px;">- common/spl/spl.c spl_get_load_buffer() wea=
k default returns map_sysmem(CONFIG_TEXT_BASE + offset, 0).</div></div><div=
 data-zone-id=3D"0" data-line-index=3D"15" data-line=3D"true" style=3D"marg=
in-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=
=3D"font-size: 14px;">- Status: unfixed on origin/next 1f8da958b8a (7b4a770=
3378 only added the =3D=3D 0 rejection and the short-read check; a complete=
, padded file with a forged large fdt_totalsize still passes both).</div></=
div><div data-zone-id=3D"0" data-line-index=3D"16" data-line=3D"true" style=
=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"aut=
o" style=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-=
line-index=3D"17" data-line=3D"true" style=3D"margin-top: 4px; margin-botto=
m: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">Roo=
t cause chain</div></div><div data-zone-id=3D"0" data-line-index=3D"18" dat=
a-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: =
1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></div></div><div dat=
a-zone-id=3D"0" data-line-index=3D"19" data-line=3D"true" style=3D"margin-t=
op: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"=
font-size: 14px;">&nbsp;&nbsp;&nbsp; SPL boots a FIT from the boot medium (=
BOOT_DEVICE_RAM test setup:</div></div><div data-zone-id=3D"0" data-line-in=
dex=3D"20" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px;=
 line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&nbs=
p;&nbsp; the FIT is placed at CONFIG_SPL_LOAD_FIT_ADDRESS)</div></div><div =
data-zone-id=3D"0" data-line-index=3D"21" data-line=3D"true" style=3D"margi=
n-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=
=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp;&nbsp; spl_simple_fit_read():</div=
></div><div data-zone-id=3D"0" data-line-index=3D"22" data-line=3D"true" st=
yle=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"=
auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; &nbsp;&nbsp; size =3D =
fdt_totalsize(fit_header) &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; // attac=
ker-controlled, unverified, unbounded</div></div><div data-zone-id=3D"0" da=
ta-line-index=3D"23" data-line=3D"true" style=3D"margin-top: 4px; margin-bo=
ttom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">=
&nbsp;&nbsp; &nbsp; &nbsp;&nbsp; board_spl_fit_buffer_addr(size, size, 1)</=
div></div><div data-zone-id=3D"0" data-line-index=3D"24" data-line=3D"true"=
 style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=
=3D"auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp=
; malloc_cache_aligned(size) &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p;&nbsp; // SPL heap too small for 16 MiB -&gt; fails</div></div><div data-=
zone-id=3D"0" data-line-index=3D"25" data-line=3D"true" style=3D"margin-top=
: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"fo=
nt-size: 14px;">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp;&nbsp; pr_err("Could not g=
et FIT buffer of %lu bytes")</div></div><div data-zone-id=3D"0" data-line-i=
ndex=3D"26" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px=
; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&nb=
sp; &nbsp; &nbsp; &nbsp;&nbsp; buf =3D spl_get_load_buffer(0, size) &nbsp; =
&nbsp; &nbsp; &nbsp; // -&gt; CONFIG_TEXT_BASE (0x42000000)</div></div><div=
 data-zone-id=3D"0" data-line-index=3D"27" data-line=3D"true" style=3D"marg=
in-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=
=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; &nbsp;&nbsp; info-&gt;read(info, =
0, size, buf) &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; // memmove o=
f the full 16 MiB</div></div><div data-zone-id=3D"0" data-line-index=3D"28"=
 data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-heig=
ht: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; =
&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp;&nbsp; // the fallback window [0x42000000,0x43000000) covers the<=
/div></div><div data-zone-id=3D"0" data-line-index=3D"29" data-line=3D"true=
" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=
=3D"auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; /=
/ active SPL stack (initial SP=3D0x43000000, grows down) and</div></div><di=
v data-zone-id=3D"0" data-line-index=3D"30" data-line=3D"true" style=3D"mar=
gin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" styl=
e=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; // live data, a=
ll overwritten</div></div><div data-zone-id=3D"0" data-line-index=3D"31" da=
ta-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height:=
 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp;&nbsp; // BEFORE spl_simple_fit_parse()/fit_config_verify()</div></d=
iv><div data-zone-id=3D"0" data-line-index=3D"32" data-line=3D"true" style=
=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"aut=
o" style=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-=
line-index=3D"33" data-line=3D"true" style=3D"margin-top: 4px; margin-botto=
m: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">Wit=
h the return-address spray in the tail of the 16 MiB blob, ret after the re=
ad jumps to attacker shellcode; the exploit initializes the PL011 UART and =
prints a marker (semihosting exit), with no signature-verification output -=
- the code executes before fit_config_verify() runs. The control run of the=
 same signed, unpadded FIT shows the full chain: sha256,rsa2048:dev+ OK and=
 the successful boot.</div></div><div data-zone-id=3D"0" data-line-index=3D=
"34" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-=
height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></div></div>=
<div data-zone-id=3D"0" data-line-index=3D"35" data-line=3D"true" style=3D"=
margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" s=
tyle=3D"font-size: 14px;">Impact</div></div><div data-zone-id=3D"0" data-li=
ne-index=3D"36" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom:=
 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br><=
/div></div><div data-zone-id=3D"0" data-line-index=3D"37" data-line=3D"true=
" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=
=3D"auto" style=3D"font-size: 14px;">Pre-verification code execution in SPL=
 on ARM64 (QEMU virt test setup: SPL at 0x41000000, CONFIG_TEXT_BASE=3D0x42=
000000; the 16 MiB fallback window [0x42000000,0x43000000) exactly covers t=
he active SPL stack and live data). The generic path (spl_simple_fit_read()=
 plus the weak board_spl_fit_buffer_addr()/spl_get_load_buffer() defaults) =
is built for all boards using CONFIG_SPL_LOAD_FIT -- 88 upstream defconfigs=
 enable SPL_FIT_SIGNATURE, including many Rockchip-based boards (NanoPi R2S=
/R5S/R6S, OrangePi 5, Radxa ROCK 5B, ODROID-M1/M2, Khadas Edge2, Anbernic h=
andhelds, QNAP TS-433, ...), Intel SoCFPGA Agilex/Stratix10, and ASPEED AST=
2600. The CONFIG_TEXT_BASE malloc-failure fallback applies where the weak d=
efaults are used; boards may override these functions (e.g. <a class=3D"not=
-doclink" href=3D"http://i.MX" linkid=3D"YoUZKdyccv" target=3D"_blank" rel=
=3D"noopener noreferrer" style=3D"transition: color 0.3s ease 0s; cursor: p=
ointer; text-decoration: none; color: rgb(20, 86, 240);">i.MX</a>&nbsp;over=
rides board_spl_fit_buffer_addr(), AST2600 overrides spl_get_load_buffer() =
to return CONFIG_SYS_LOAD_ADDR), so exploitability is board-layout-specific=
. In the firmware samples we audited (OpenWrt NanoPi R5S etc.) we did not o=
bserve an enforced SPL required-config-signature policy (a limited sample, =
not a survey), so the strict bypass is latent there.</div></div><div data-z=
one-id=3D"0" data-line-index=3D"38" data-line=3D"true" style=3D"margin-top:=
 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"fon=
t-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-line-index=3D"3=
9" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-he=
ight: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">Suggested fix</div=
></div><div data-zone-id=3D"0" data-line-index=3D"40" data-line=3D"true" st=
yle=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"=
auto" style=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"0" da=
ta-line-index=3D"41" data-line=3D"true" style=3D"margin-top: 4px; margin-bo=
ttom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">=
- Bound fdt_totalsize by the capacity of the buffer the FIT will be read in=
to (e.g. a board-sized CONFIG_SPL_FIT_MAX_SIZE) before allocating/reading; =
note that CONFIG_SPL_FIT_SIGNATURE_MAX_SIZE defaults to 0x10000000, which w=
ould not block this 16 MiB case.</div></div><div data-zone-id=3D"0" data-li=
ne-index=3D"42" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom:=
 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">- Do =
not blindly fall back to CONFIG_TEXT_BASE when the malloc fails: the fallba=
ck buffer capacity must be validated before info-&gt;read() copies size byt=
es into it.</div></div><div data-zone-id=3D"0" data-line-index=3D"43" data-=
line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.=
6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></div></div><div data-=
zone-id=3D"0" data-line-index=3D"44" data-line=3D"true" style=3D"margin-top=
: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"fo=
nt-size: 14px;">Exploit availability</div></div><div data-zone-id=3D"0" dat=
a-line-index=3D"45" data-line=3D"true" style=3D"margin-top: 4px; margin-bot=
tom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><=
br></div></div><div data-zone-id=3D"0" data-line-index=3D"46" data-line=3D"=
true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div=
 dir=3D"auto" style=3D"font-size: 14px;">We have a working, end-to-end-veri=
fied exploit for this bug, on a test SPL built from a tree at the pinned co=
mmit 1f8da958b8a with only test-harness changes (no vulnerability fixes); a=
n independent rebuild of the same tree reproduces the identical binary (sha=
256 33b363d9cd0d42874e0d5163f3782827870924b4060963c02468b6c40681971e). Sinc=
e this mail is going to the public mailing list, we are not including the e=
xploit material in it for now: for ethical considerations we do not publish=
 working exploits for unfixed bugs ahead of the fixes, and we plan to publi=
sh the full material once a fix is merged. In the meantime, if any maintain=
er would like to verify or review it, we are happy to provide it privately.=
</div></div><div data-zone-id=3D"0" data-line-index=3D"47" data-line=3D"tru=
e" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div di=
r=3D"auto" style=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"=
0" data-line-index=3D"48" data-line=3D"true" style=3D"margin-top: 4px; marg=
in-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14=
px;">Thanks,</div></div><div data-zone-id=3D"0" data-line-index=3D"49" data=
-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1=
.6;"><div dir=3D"auto" style=3D"font-size: 14px;">Chengxi Chen, Tong Liu fr=
om StepFun</div></div></div><div id=3D"editor_version_1.26.4_6n1wRcJK" styl=
e=3D"word-break:break-word;"><div data-zone-id=3D"0" data-line-index=3D"0" =
data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-heigh=
t: 1.6;"><div style=3D"text-align: center;"><span style=3D"color: rgb(143, =
149, 158);">---------------------------------------------------------------=
---------------------------------------------------------------------------=
-------- </span>
</div></div><div data-zone-id=3D"0" data-line-index=3D"1" data-line=3D"true=
" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><span st=
yle=3D"font-size: 12px;"><span style=3D"color: rgb(143, 149, 158);">=E6=AD=
=A4=E9=82=AE=E4=BB=B6=E5=8F=8A=E5=85=B6=E9=99=84=E4=BB=B6=E4=BB=85=E4=BE=9B=
=E6=8C=87=E5=AE=9A=E7=9A=84=E6=94=B6=E4=BB=B6=E4=BA=BA=E4=BD=BF=E7=94=A8=EF=
=BC=8C=E5=8F=AF=E8=83=BD=E5=8C=85=E5=90=AB=E6=9C=AC=E5=85=AC=E5=8F=B8=E7=9A=
=84=E6=9C=BA=E5=AF=86=E6=88=96=E5=8F=97=E6=B3=95=E5=BE=8B=E4=BF=9D=E6=8A=A4=
=E7=9A=84=E4=BF=A1=E6=81=AF=E3=80=82=E6=9C=AA=E7=BB=8F=E6=8E=88=E6=9D=83=EF=
=BC=8C=E4=B8=A5=E7=A6=81=E4=BB=BB=E4=BD=95=E5=BD=A2=E5=BC=8F=E7=9A=84=E4=BD=
=BF=E7=94=A8=E3=80=81=E6=8A=AB=E9=9C=B2=E3=80=81=E5=A4=8D=E5=88=B6=E6=88=96=
=E4=BC=A0=E6=92=AD=E3=80=82=E5=A6=82=E6=82=A8=E8=AF=AF=E6=94=B6=E6=AD=A4=E9=
=82=AE=E4=BB=B6=EF=BC=8C=E8=AF=B7=E7=AB=8B=E5=8D=B3=E9=80=9A=E7=9F=A5=E5=8F=
=91=E4=BB=B6=E4=BA=BA=E5=B9=B6=E5=88=A0=E9=99=A4=E8=AF=A5=E9=82=AE=E4=BB=B6=
=E5=8F=8A=E9=99=84=E4=BB=B6=E3=80=82=E4=BB=BB=E4=BD=95=E6=9C=AA=E7=BB=8F=E6=
=8E=88=E6=9D=83=E7=9A=84=E4=BD=BF=E7=94=A8=E6=88=96=E6=8A=AB=E9=9C=B2=E5=8F=
=AF=E8=83=BD=E8=BF=9D=E5=8F=8D=E6=B3=95=E5=BE=8B=E6=88=96=E5=85=AC=E5=8F=B8=
=E4=BF=A1=E6=81=AF=E5=AE=89=E5=85=A8=E6=94=BF=E7=AD=96=E3=80=82</span></spa=
n>
</div><div data-zone-id=3D"0" data-line-index=3D"2" data-line=3D"true" styl=
e=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><span style=3D=
"font-size: 12px;"><span style=3D"color: rgb(143, 149, 158);"> This email a=
nd any attachments are intended solely for the designated recipient(s) and =
may contain confidential or legally privileged information belonging to the=
 company. Any unauthorized use, disclosure, copying, or distribution is str=
ictly prohibited. If you have received this email in error, please notify t=
he sender immediately and delete it and any attachments. Unauthorized use o=
r disclosure may violate laws or the company=E2=80=99s information security=
 policy.</span></span>
</div></div>
--7f1ef73f9135d7fb2b1532e3c65ad82675aca4cb53cdc524e648985e4f37--
