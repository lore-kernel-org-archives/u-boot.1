Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE42606A690
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 15:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BGVJD0XE;
	dkim=pass (1024-bit key) header.d=stepfun.com header.i=@stepfun.com header.a=rsa-sha256 header.s=feishu2401291358 header.b=1yLpA92d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 896F5405A4;
	Wed, 30 Dec 2026 15:16:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tjwiRiFwsNMX; Wed, 30 Dec 2026 15:16:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DE9B94057E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798643787;
	b=TBKKDeEWF9BxHhF7qHctIbVXL8QBl4UFT+7Q8eNYXVO/1RmeWQmLzRzubDKU8uM4JgWK
	 Y9jJCH4fBNLPtDv49DJDelPIy3p+vqm2AEdJTaTS+3sXCY9a0Xl7ex/qszZ4hAOSAnZbm
	 +oyzQtx78PxygNk6vJfePuW95RSNd78QFaEkt3M1+2RSXlTL7Dv7J2Gw/mRlW8iyDibk1
	 FxUz02UAnSMxwuymBKJAjIZnkYY2T0tTLbh7I7mIOJQg5+NLMljj2eD9ldmD7aLh3CebC
	 LU5w3dKDG88Nsg1PBvQSYjzaOGyv9i2NrQWkCtjiJNcUp6QZQn13ut8Fkmu6t/p5pSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798643787;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Content-Transfer-Encoding:Date:To:Cc:Mime-Version:
	 Content-Type:Message-Id:Subject:From:X-Lms-Return-Path:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=guqIxdFdGa7xiy7grO1QzcSJ8bIk0SrI0XLcOPXnMyo=;
	b=CcWgzFDI5pYKl5QqQm+OyoHoI0vaTCG7pPOBB7w8LhrcZ3MC3hOjPTlg76ZRYWKDe0lB
	 jWZNnyjbeBSVLsM9SiKEXOfdMnCH13m++/o7pcz/OW9weAKWv0UTriBVIcikDN8jUzI9S
	 1MLLF3pSD6TxJHPaRtuJiKYbHfSqqOxppD9ZTIOu03L6WKfRg7tnQAiGL1vjisKAguK29
	 ZvWkvSCArllgf5ZKWIFX82X6PQnKqFNmuMahgpbrf9UaLqgErGFnMSjP+HAKwH0mzY/0R
	 1XsXnlIRA15Kg00DQjYsF5fqvnPu6lgUpNvAomttM/aIVHAL93kjotLUaCy2BVG/IsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798643787;
	bh=guqIxdFdGa7xiy7grO1QzcSJ8bIk0SrI0XLcOPXnMyo=;
	h=Date:To:Cc:Subject:From:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BGVJD0XEHnyt7U3no37t+Czh9klyXGMRsq0rFOUllR8hIY3SsORqJ9f+RMJONkxbK
	 HYLv6RVVNa/FgtBA0QCn8oCmdEh/cEjCiElxX+8BpxGKK7DDpv89cBtwmaLlKiCtY9
	 38Y0KPDXz+4sWmuivC7459uG21b8YEBbezD2gsUu3GB1fqV8f7vkkM8u8qb8H99dbD
	 HGEJR73djr8CRETGxkES8uMBXUPQqIEQ/UEHZ9XYVQ1016gst7nlNsHh4BBzJzjvUb
	 /Dpf64e7sYvA73h2axdxcW+n9WduKEKcdPni1lunuo50rCg+Zcko2UWWV7r1ghdENt
	 k3ZMmbNSnfb1Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE9B94057E;
	Wed, 30 Dec 2026 15:16:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B055ED7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:56:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A1A14606D9
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:56:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HYoJkj3b4LIm for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 14:56:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ADC89606D7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=209.127.231.48
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.127.231.48;
 helo=va-2-48.ptr.blmpb.com; envelope-from=i-liutong@stepfun.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=stepfun.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=stepfun.com header.i=@stepfun.com header.a=rsa-sha256
 header.s=feishu2401291358 header.b=1yLpA92d
Received: from va-2-48.ptr.blmpb.com (va-2-48.ptr.blmpb.com [209.127.231.48])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ADC89606D7
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:56:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2401291358; d=stepfun.com; t=1798641676; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=guqIxdFdGa7xiy7grO1QzcSJ8bIk0SrI0XLcOPXnMyo=;
 b=1yLpA92dR+8Ek9kISDgY91Yn5gnf5DUCtcZEkEsWIUKtM9e8RiwdD05SQ7zeoY8O3kFm+d
 h0fvRBihIv2FVl+bNk5gL95lxOpVpSQ+MpDmLk5j/JXhFSNT+mvWRU/xSDnM9tzSIPOSp+
 zrbV0Uymor+Li+DBaOU9ZnNdIupO0hw=
Content-Transfer-Encoding: quoted-printable
Date: Wed, 30 Dec 2026 22:41:14 +0800
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Cc: "Tom Rini" <trini@konsulko.com>, 
 "Joao Marcos Costa" <joaomarcos.costa@bootlin.com>, 
 "Richard Genoud" <richard.genoud@bootlin.com>, 
 =?utf-8?q?=E5=88=98=E9=80=9A?= <i-liutong@stepfun.com>, 
 "Chengxi Chen" <mrrtcl@qq.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Message-Id: <d30a3c6917e60a476bf9362206fc937249eb1afc.92130c25.56c4.49d3.a2fb.7c63c9302633@feishu.cn>
Subject: fs/squashfs: LREG file_size=UINT64_MAX -> controlled fs_close()
 callback (security)
From: =?utf-8?q?=E5=88=98=E9=80=9A?= <i-liutong@stepfun.com>
X-Lms-Return-Path: <lba+16b35180a+25e69e+lists.u-boot-project.org+i-liutong@stepfun.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

We are writing to report a security vulnerability we found in U-Boot's Squa=
shFS filesystem support that results in attacker-controlled code execution =
in U-Boot proper.

Summary

An LREG inode with file_size=3DUINT64_MAX makes fs_size() return loff_t -1;=
 fs_read_alloc() computes memalign(align, size + 1) on a ulong, which wraps=
 to 0, and sqfs then memcpy()s a 4096-byte block into the 0x20-byte chunk. =
The dlmalloc cleanup path turns this into a controlled call of fstype_info[=
squashfs].close via fs_close(). The result is attacker-controlled code exec=
ution in U-Boot proper, from a crafted boot medium. Reachable, on builds wh=
ere the bootstd script method is enabled, from the default "bootflow scan -=
lb" through the optional boot.bmp logo read. Underlying SquashFS metadata h=
andling since c510061303 (v2020.10); the optional boot.bmp logo read was ad=
ded in 24d8e1b37b (v2023.04), and the current fs_read_alloc() path dates fr=
om de7b5a8a1a (v2023.10) (before that, the helper took a uint size, so the =
truncation arithmetic differed). Still present on origin/next 1f8da958b8a (=
2026-12-29), verified statically and dynamically.

Threat model: the attacker controls only the boot medium (a crafted SquashF=
S boot filesystem); the boot command is fixed and not attacker-controlled.

Affected code / versions

- fs/squashfs/sqfs.c sqfs_size_nest() -- LREG path copies the on-disk 64-bi=
t file_size into loff_t *size with no validation (introduced with the Squas=
hFS support, c5100613037, v2020.10). This is the root cause.
- fs/fs.c fs_read_alloc() -- memalign(align, size + 1) where size is a ulon=
g; loff_t -1 becomes UINT64_MAX and size + 1 wraps to 0 (de7b5a8a1ac, v2023=
.10). Generic hardening at the same boundary.
- Reachability: boot/bootmeth-uclass.c bootmeth_alloc_other() passes the fs=
_size() result to fs_read_alloc() with no sign/limit check (24d8e1b37b9, v2=
023.04).

Root cause chain

=C2=A0=C2=A0=C2=A0 bootflow scan -lb
=C2=A0=C2=A0 =C2=A0=C2=A0 bootmeth_script (boot.scr parsed) -> optional log=
o read "boot.bmp"
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 bootmeth_alloc_other():
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 ret =3D fs_size(path, &size) =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0=C2=A0 // return value ignored; size =3D loff_t -1
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 sqfs_size() -> sqfs_size_nes=
t():
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 *size =3D le64(lreg->=
file_size) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /=
/ UINT64_MAX copied unchecked into loff_t
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 fs_read_alloc(path, size, 0, &buf) =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // size =3D -=
1
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 memalign(align, size + 1) =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 // (u64)-1 + 1 wraps to 0 -> min chunk (0x20)
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 fs_read(fname, addr, 0, size=
, ...) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // len =3D -1
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 sqfs_read_nest():
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 len =3D finfo.=
size =3D UINT64_MAX =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 // clamp checks ineffective
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 memcpy(buf, da=
ta, table_size=3D4096) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 // 4096 B i=
nto the 0x20 chunk
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 cleanup: free(dirs) -=
> dlmalloc unlink(fake chunk) =C2=A0 // no safe-unlink checks
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 *(fstype_info[=
FS_TYPE_SQUASHFS] + 0x48) =3D BK =C2=A0 =C2=A0 =C2=A0 // .close function po=
inter overwritten
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 fs_close(): calls the=
 overwritten pointer =C2=A0 =C2=A0 =C2=A0=C2=A0 // controlled PC

Impact

Controlled code execution in U-Boot proper from a crafted SquashFS image on=
 the boot medium, via the default "bootflow scan -lb" script method's optio=
nal logo read. Verified exploit: heap overflow -> dlmalloc unlink() -> fsty=
pe_info[FS_TYPE_SQUASHFS].close hijack -> controlled call prints a marker a=
nd then calls hang(), which exits the sandbox (non-PIE, ASLR disabled; with=
 CONFIG_UNIT_TEST's dlmalloc DEBUG checks satisfied/bypassed by the crafted=
 chunk). Severity of the class is not limited to this demonstration: the pr=
imitive is a controlled function-pointer call in the bootloader.

Real-world reachability: requires a build with CONFIG_FS_SQUASHFS plus the =
bootstd script method reaching boot.bmp on a SquashFS boot filesystem. That=
 combination already exists in upstream defconfigs: ringneck-px30_defconfig=
, mvebu_espressobin_ultra-88f3720_defconfig and sandbox_defconfig all resol=
ve to CONFIG_FS_SQUASHFS=3Dy (CMD_SQUASHFS selects FS_SQUASHFS), CONFIG_BOO=
TMETH_SCRIPT=3Dy and a default bootcmd of "bootflow scan -lb"; in the vendo=
r firmware samples we audited we did not observe this combination (a limite=
d sample, not a survey). The underlying metadata-handling bug class is reac=
hable by any other caller that sizes an allocation from an on-disk size.

Suggested fix

- Validate file_size where the LREG inode is parsed (reject values that do =
not fit in loff_t / exceed the filesystem size), and bound the block-list/l=
ength arithmetic in sqfs_read_nest().
- Check the fs_size() return value in bootmeth_alloc_other() and reject neg=
ative sizes before passing them on.
- Make fs_read_alloc() reject sizes it cannot allocate (e.g. a size whose s=
ize + 1 would wrap, or that exceeds the malloc pool), since fs_size() hands=
 it an attacker-derived loff_t.

Exploit availability

We have a working, end-to-end-verified exploit for this bug, on test binari=
es built from a tree at the pinned commit 1f8da958b8a with only test-harnes=
s changes (no vulnerability fixes). Since this mail is going to the public =
mailing list, we are not including the exploit material in it for now: for =
ethical considerations we do not publish working exploits for unfixed bugs =
ahead of the fixes, and we plan to publish the full material once a fix is =
merged. In the meantime, if any maintainer would like to verify or review i=
t, we are happy to provide it privately.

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
