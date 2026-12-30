Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6CE1606A68D
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 15:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=p8JHzNe+;
	dkim=pass (1024-bit key) header.d=stepfun.com header.i=@stepfun.com header.a=rsa-sha256 header.s=feishu2401291358 header.b=qmIHjsIw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 958F960706;
	Wed, 30 Dec 2026 15:16:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qau8bY47cmPP; Wed, 30 Dec 2026 15:16:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8C890606D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798643785;
	b=duPdvNGuxQFe0fINok4QCpWDU9T6EdK+gC+xN9l50WTWaVuyRuiqFMx/z3UlikckEjWe
	 kagFr64X/rds6LbqVwBHhhsJ3eDu2reSCuIeQ9oB54wmL2d/q8sd2QAvtpQgMVubztYQx
	 E6U1zk6mZ/3NME8miZPlXcC+uXCbiind7crighIIoCVap8E0wMNMZj4bBzV9sepDTk3u2
	 6cXoMlGxDw7PaY37gBXzFDfzPVDbjaNAMDf+bt2y7wbgbQGgYfVFxKxpVD6gY8GfnS7Uz
	 5JQ8uBSxHcXLMrOhlQ22+juJ/zU5B1CsJAAn0i7LeSxd1O8AChSik99L5URqPomCOTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798643785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Date:To:Cc:Subject:Message-Id:From:Mime-Version:
	 X-Lms-Return-Path:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4K/cKrXwzXEnk9q9ppZGo6clJbuvYd8kRMNlM/hNmCE=;
	b=dh3Fdx86hP5L1mzhzmItRdMsPxw3x9rMKUinEFqKsOj3CJakiOpM3i3rKtL23BSMMpRz
	 eBjyftynz9zlX+eWkkr9DGyWDUpBKnybAZt9lPUI/RbtGwC+sR3YOV1EbNU+uMMDUV9LJ
	 rMm8OJPdkA5U8iAuLA2h6niN4mG7e3Nw5wzCTvhRzA96ZEiw1Pl6UbvHeNT9HI2pC8rhX
	 eaMBu7nHe1II2889r4O1QTFQ/aaR+WzHwbj1ZJCz0A2S+nRtpfEXXI3g6b87p7eqaMjKn
	 OQl0sm2C6MDK5kyd49F0zVh37N2AfB37aBvQKZZTntfr1NQrfjGXJxxUxswGJ1zpyxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=stepfun.com;
	dkim=pass header.d=stepfun.com header.i=@stepfun.com header.a=rsa-sha256 header.s=feishu2401291358 header.b=qmIHjsIw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798643785;
	bh=4K/cKrXwzXEnk9q9ppZGo6clJbuvYd8kRMNlM/hNmCE=;
	h=Date:To:Cc:Subject:From:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=p8JHzNe+6uj++/OtmJ8E/vP+/FPp9ouVRHX5BozhBvLqs07FJzU/XVUMsMXkGOB+u
	 y4LIX9kBWgu9kqs/PGL3PZDlY8CUoR8yeX4RZV51h4Sb4nbVXGD7Hufu6rxtFSjiiR
	 lTfMcy53/SaRu/p7Qt52BhlDb/qzRiGVq3b1BMjEEQWJJcE8jCqDdVedijqyhWCVqm
	 0iPNL9u2DvG7Iz0wqmWA84t8Wu9HK04WkmBqCIN+5nzlL0eReqrEJ4awxFym9v7NB5
	 ZB0z962kMb01I52DscILx0Vg/AMspr0NKhdM11+1PkYP4PUNIHAvHNX94DyR6A2Y/i
	 73q9Pc33JQ7XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C890606D9;
	Wed, 30 Dec 2026 15:16:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B5722F5
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:44:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 981D3606BF
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:44:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XX0WsQwrtMHG for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 14:44:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B9BF360678
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=209.127.231.18
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.127.231.18;
 helo=va-2-18.ptr.blmpb.com; envelope-from=i-liutong@stepfun.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=stepfun.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=stepfun.com header.i=@stepfun.com
 header.a=rsa-sha256 header.s=feishu2401291358 header.b=qmIHjsIw
Received: from va-2-18.ptr.blmpb.com (va-2-18.ptr.blmpb.com [209.127.231.18])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B9BF360678
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 14:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2401291358; d=stepfun.com; t=1798641891; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=4K/cKrXwzXEnk9q9ppZGo6clJbuvYd8kRMNlM/hNmCE=;
 b=qmIHjsIwMPK4vAYQo7mhAcxTAybFMg1lTO532OkXSm2iosBBEqsbbsP4D1nvmewR0MgaWs
 nkfXFNJTdzky2o7xE4/IiZXgeSHyTdegPAsovyd+iZif7uRL/cP810tCWUOKF+gMCkfYi9
 BrfFcDrzmcdYPb3XpeS4gsuqVYlObig=
Date: Wed, 30 Dec 2026 22:44:49 +0800
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Cc: "Tom Rini" <trini@konsulko.com>, 
 =?utf-8?q?=E5=88=98=E9=80=9A?= <i-liutong@stepfun.com>, 
 "Chengxi Chen" <mrrtcl@qq.com>
Subject: boot: image_locate_script() unsigned /images/default fallback
 (security)
Message-Id: <d30a3c6917e60a476bf9362206fc937249eb1afc.89fa26ee.8a63.4f8d.93ed.9b90bd4d14e3@feishu.cn>
From: =?utf-8?q?=E5=88=98=E9=80=9A?= <i-liutong@stepfun.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Lms-Return-Path: <lba+16b3518e1+d7e7b7+lists.u-boot-project.org+i-liutong@stepfun.com>
Content-Type: multipart/alternative;
 boundary=2208e332485306593ff89f0fe111a39da16ccf045457e28f6aaf630ed3cf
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

--2208e332485306593ff89f0fe111a39da16ccf045457e28f6aaf630ed3cf
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hello,

We are writing to report a security vulnerability we found in U-Boot proper=
's image_locate_script() script-loading path that results in execution of a=
rbitrary U-Boot commands despite verified boot.

Summary

"source <addr>" (and the bootmeth_script path: cmd_source_script(addr, NULL=
, NULL)) verifies the default configuration's signature, then, if that conf=
iguration has no "script" property and no config name was given, falls back=
 to the unsigned /images/default image -- e.g. an attacker-added, self-hash=
ed script -- and executes it via run_command_list(): arbitrary U-Boot comma=
nds after sha256,rsa2048:a+ passes (the added /images nodes are not part of=
 the node set covered by fit_config_verify()). The post-verification fallba=
ck defect since bcc85b96b5 (v2023.04); the /images/default mechanism since =
201d9cd2b3 (v2018.09). Still present on origin/next 1f8da958b8a (2026-12-29=
).

Threat model: the attacker controls only the boot medium (a malicious FIT i=
mage); the boot command is fixed and not attacker-controlled, the environme=
nt is not writable, and verified boot is fully enabled (FIT_SIGNATURE, FIT_=
REQUIRE_CONFIG_SIGS, FIT_FULL_CHECK, a single required=3D"conf" RSA-2048/SH=
A-256 key in the control DTB).

Affected code / versions

- boot/image-board.c image_locate_script() -- when source <addr> is invoked=
 without #config/:image (also the bootmeth_script path: cmd_source_script(a=
ddr, NULL, NULL)), the default configuration is signature-verified; if it h=
as no "script" property and confname=3D=3DNULL, the code does goto fallback=
, which loads the image named by the unsigned /images/default property and =
only checks that image's own hash, then executes it via run_command_list() =
(goto fallback + unsigned default image since bcc85b96b5f, v2023.04; the /i=
mages/default mechanism since 201d9cd2b36, v2018.09). This is the root caus=
e.
- Status: unfixed on origin/next 1f8da958b8a.

Root cause chain

=C2=A0=C2=A0=C2=A0 source 0x44000000 =C2=A0 =C2=A0 =C2=A0=C2=A0 (fixed boot=
cmd; no #config, no :image)
=C2=A0=C2=A0 =C2=A0=C2=A0 image_locate_script(buf, 0, NULL, NULL, ...)
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 !fit_uname -> default configuration node
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 verify && fit_config_verify(fit, noffset) =
=C2=A0 =C2=A0=C2=A0 // passes: sha256,rsa2048:a+
=C2=A0=C2=A0 =C2=A0 =C2=A0=C2=A0 fit_conf_get_prop_node(..., FIT_SCRIPT_PRO=
P) =C2=A0 // no "script" property
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 !confname -> goto fallback
=C2=A0=C2=A0 =C2=A0=C2=A0 fallback: fit_uname =3D get_default_image(fit) =
=C2=A0 =C2=A0=C2=A0 // unsigned /images/default
=C2=A0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=C2=A0 fit_image_get_=
node("<attacker script>") // attacker-added node
=C2=A0=C2=A0 =C2=A0=C2=A0 verify && fit_image_verify(...) =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 // attacker's own hash-1 -> p=
asses
=C2=A0=C2=A0 =C2=A0=C2=A0 -> run_command_list(attacker script data) =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 // arbitrary U-Boot commands

Only unsigned content was added: the /images/default property and the /imag=
es/<script> node (with its own matching hash-1, the sha256 of the script da=
ta) are not part of the node set covered by fit_config_verify() (on current=
 next that set is built from the configuration itself, ignoring the hashed-=
nodes property). Verified structurally: the FDT differs from the signed ori=
ginal only by the added /images/default property and /images/<script> node,=
 the corresponding FDT header offset/size updates, and the trimming of the =
unused trailing zero padding; all signed node/property contents and the str=
ings block are unchanged (byte-identical). The run output confirms the conf=
iguration signature still passes (sha256,rsa2048:a+) before the attacker sc=
ript is executed.

Impact

Any firmware whose fixed boot command (bootflow script method, where a FIT-=
format boot.scr / boot.scr.uimg is the attacker-controlled file) calls this=
 path without an explicit image, while the default configuration is signatu=
re-protected but has no "script" property (the normal shape of a kernel FIT=
), executes arbitrary U-Boot commands from an attacker-modified boot image =
despite verified boot. The default-reachable paths are present in upstream =
defaults: the AM62x Beagle boards and several NXP i.MX<http://i.MX>=C2=A0EV=
K defconfigs default to "bootflow scan -lb", the apple_m1 (Asahi Linux) def=
config defaults to "bootflow scan -b", and the classic distro_bootcmd patte=
rn used by much vendor firmware runs "source ${scriptaddr}". In the firmwar=
e samples we audited (OpenWrt NanoPi R5S, OpenWrt sunxi, Radxa ROCK 5B SPI)=
, none enforce required=3D"conf" configuration signatures today (a limited =
sample, not a survey), so the bypass activates for builds that do.

Suggested fix

- When verification is enabled, both fallback entries (the default configur=
ation found but with no "script" property, and no default configuration fou=
nd) should fail closed instead of falling back to an unsigned /images/defau=
lt image (the fallback predates configuration signatures and was never sign=
ature-aware).
- Alternatively, restrict the fallback to images covered by the node set pr=
otected by the configuration signature.

Exploit availability

We have a working, end-to-end-verified exploit for this bug, on the fixed s=
ource 0x44000000 boot path, using test binaries built from a tree at the pi=
nned commit 1f8da958b8a with only test-harness changes (no vulnerability fi=
xes); the bootmeth_script entry reaches the same image_locate_script(..., N=
ULL, NULL) call by code inspection. Since this mail is going to the public =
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
--2208e332485306593ff89f0fe111a39da16ccf045457e28f6aaf630ed3cf
Content-Transfer-Encoding: quoted-printable
Content-Type: text/html; charset=UTF-8

<div id=3D"editor_version_7.19.1_wNXpStSR" style=3D"word-break:break-word;"=
><div data-zone-id=3D"0" data-line-index=3D"0" data-line=3D"true" style=3D"=
margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" s=
tyle=3D"font-size: 14px;">Hello,</div></div><div data-zone-id=3D"0" data-li=
ne-index=3D"1" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: =
4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></=
div></div><div data-zone-id=3D"0" data-line-index=3D"2" data-line=3D"true" =
style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=
=3D"auto" style=3D"font-size: 14px;">We are writing to report a security vu=
lnerability we found in U-Boot proper's image_locate_script() script-loadin=
g path that results in execution of arbitrary U-Boot commands despite verif=
ied boot.</div></div><div data-zone-id=3D"0" data-line-index=3D"3" data-lin=
e=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"=
><div dir=3D"auto" style=3D"font-size: 14px;"><br></div></div><div data-zon=
e-id=3D"0" data-line-index=3D"4" data-line=3D"true" style=3D"margin-top: 4p=
x; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-s=
ize: 14px;">Summary</div></div><div data-zone-id=3D"0" data-line-index=3D"5=
" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-hei=
ght: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></div></div><di=
v data-zone-id=3D"0" data-line-index=3D"6" data-line=3D"true" style=3D"marg=
in-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=
=3D"font-size: 14px;">"source &lt;addr&gt;" (and the bootmeth_script path: =
cmd_source_script(addr, NULL, NULL)) verifies the default configuration's s=
ignature, then, if that configuration has no "script" property and no confi=
g name was given, falls back to the unsigned /images/default image -- e.g. =
an attacker-added, self-hashed script -- and executes it via run_command_li=
st(): arbitrary U-Boot commands after sha256,rsa2048:a+ passes (the added /=
images nodes are not part of the node set covered by fit_config_verify()). =
The post-verification fallback defect since bcc85b96b5 (v2023.04); the /ima=
ges/default mechanism since 201d9cd2b3 (v2018.09). Still present on origin/=
next 1f8da958b8a (2026-12-29).</div></div><div data-zone-id=3D"0" data-line=
-index=3D"7" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4p=
x; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></di=
v></div><div data-zone-id=3D"0" data-line-index=3D"8" data-line=3D"true" st=
yle=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"=
auto" style=3D"font-size: 14px;">Threat model: the attacker controls only t=
he boot medium (a malicious FIT image); the boot command is fixed and not a=
ttacker-controlled, the environment is not writable, and verified boot is f=
ully enabled (FIT_SIGNATURE, FIT_REQUIRE_CONFIG_SIGS, FIT_FULL_CHECK, a sin=
gle required=3D"conf" RSA-2048/SHA-256 key in the control DTB).</div></div>=
<div data-zone-id=3D"0" data-line-index=3D"9" data-line=3D"true" style=3D"m=
argin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" st=
yle=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-line-=
index=3D"10" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4p=
x; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">Affected=
 code / versions</div></div><div data-zone-id=3D"0" data-line-index=3D"11" =
data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-heigh=
t: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></div></div><div =
data-zone-id=3D"0" data-line-index=3D"12" data-line=3D"true" style=3D"margi=
n-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=
=3D"font-size: 14px;">- boot/image-board.c image_locate_script() -- when so=
urce &lt;addr&gt; is invoked without #config/:image (also the bootmeth_scri=
pt path: cmd_source_script(addr, NULL, NULL)), the default configuration is=
 signature-verified; if it has no "script" property and confname=3D=3DNULL,=
 the code does goto fallback, which loads the image named by the unsigned /=
images/default property and only checks that image's own hash, then execute=
s it via run_command_list() (goto fallback + unsigned default image since b=
cc85b96b5f, v2023.04; the /images/default mechanism since 201d9cd2b36, v201=
8.09). This is the root cause.</div></div><div data-zone-id=3D"0" data-line=
-index=3D"13" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4=
px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">- Statu=
s: unfixed on origin/next 1f8da958b8a.</div></div><div data-zone-id=3D"0" d=
ata-line-index=3D"14" data-line=3D"true" style=3D"margin-top: 4px; margin-b=
ottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"=
><br></div></div><div data-zone-id=3D"0" data-line-index=3D"15" data-line=
=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;">=
<div dir=3D"auto" style=3D"font-size: 14px;">Root cause chain</div></div><d=
iv data-zone-id=3D"0" data-line-index=3D"16" data-line=3D"true" style=3D"ma=
rgin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" sty=
le=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-line-i=
ndex=3D"17" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px=
; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&nb=
sp;&nbsp; source 0x44000000 &nbsp; &nbsp; &nbsp;&nbsp; (fixed bootcmd; no #=
config, no :image)</div></div><div data-zone-id=3D"0" data-line-index=3D"18=
" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-hei=
ght: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp;=
&nbsp; image_locate_script(buf, 0, NULL, NULL, ...)</div></div><div data-zo=
ne-id=3D"0" data-line-index=3D"19" data-line=3D"true" style=3D"margin-top: =
4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font=
-size: 14px;">&nbsp;&nbsp; &nbsp; &nbsp;&nbsp; !fit_uname -&gt; default con=
figuration node</div></div><div data-zone-id=3D"0" data-line-index=3D"20" d=
ata-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height=
: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; &n=
bsp;&nbsp; verify &amp;&amp; fit_config_verify(fit, noffset) &nbsp; &nbsp;&=
nbsp; // passes: sha256,rsa2048:a+</div></div><div data-zone-id=3D"0" data-=
line-index=3D"21" data-line=3D"true" style=3D"margin-top: 4px; margin-botto=
m: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nb=
sp;&nbsp; &nbsp; &nbsp;&nbsp; fit_conf_get_prop_node(..., FIT_SCRIPT_PROP) =
&nbsp; // no "script" property</div></div><div data-zone-id=3D"0" data-line=
-index=3D"22" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4=
px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&=
nbsp; &nbsp; &nbsp; &nbsp;&nbsp; !confname -&gt; goto fallback</div></div><=
div data-zone-id=3D"0" data-line-index=3D"23" data-line=3D"true" style=3D"m=
argin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" st=
yle=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp;&nbsp; fallback: fit_uname =3D =
get_default_image(fit) &nbsp; &nbsp;&nbsp; // unsigned /images/default</div=
></div><div data-zone-id=3D"0" data-line-index=3D"24" data-line=3D"true" st=
yle=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"=
auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &=
nbsp; &nbsp;&nbsp; fit_image_get_node("&lt;attacker script&gt;") // attacke=
r-added node</div></div><div data-zone-id=3D"0" data-line-index=3D"25" data=
-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1=
.6;"><div dir=3D"auto" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp;&nbsp;=
 verify &amp;&amp; fit_image_verify(...) &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;=
 &nbsp; &nbsp; &nbsp; &nbsp; // attacker's own hash-1 -&gt; passes</div></d=
iv><div data-zone-id=3D"0" data-line-index=3D"26" data-line=3D"true" style=
=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"aut=
o" style=3D"font-size: 14px;">&nbsp;&nbsp; &nbsp;&nbsp; -&gt; run_command_l=
ist(attacker script data) &nbsp; &nbsp; &nbsp; &nbsp; // arbitrary U-Boot c=
ommands</div></div><div data-zone-id=3D"0" data-line-index=3D"27" data-line=
=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;">=
<div dir=3D"auto" style=3D"font-size: 14px;"><br></div></div><div data-zone=
-id=3D"0" data-line-index=3D"28" data-line=3D"true" style=3D"margin-top: 4p=
x; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-s=
ize: 14px;">Only unsigned content was added: the /images/default property a=
nd the /images/&lt;script&gt; node (with its own matching hash-1, the sha25=
6 of the script data) are not part of the node set covered by fit_config_ve=
rify() (on current next that set is built from the configuration itself, ig=
noring the hashed-nodes property). Verified structurally: the FDT differs f=
rom the signed original only by the added /images/default property and /ima=
ges/&lt;script&gt; node, the corresponding FDT header offset/size updates, =
and the trimming of the unused trailing zero padding; all signed node/prope=
rty contents and the strings block are unchanged (byte-identical). The run =
output confirms the configuration signature still passes (sha256,rsa2048:a+=
) before the attacker script is executed.</div></div><div data-zone-id=3D"0=
" data-line-index=3D"29" data-line=3D"true" style=3D"margin-top: 4px; margi=
n-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14p=
x;"><br></div></div><div data-zone-id=3D"0" data-line-index=3D"30" data-lin=
e=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"=
><div dir=3D"auto" style=3D"font-size: 14px;">Impact</div></div><div data-z=
one-id=3D"0" data-line-index=3D"31" data-line=3D"true" style=3D"margin-top:=
 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"fon=
t-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-line-index=3D"3=
2" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-he=
ight: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">Any firmware whose=
 fixed boot command (bootflow script method, where a FIT-format boot.scr / =
boot.scr.uimg is the attacker-controlled file) calls this path without an e=
xplicit image, while the default configuration is signature-protected but h=
as no "script" property (the normal shape of a kernel FIT), executes arbitr=
ary U-Boot commands from an attacker-modified boot image despite verified b=
oot. The default-reachable paths are present in upstream defaults: the AM62=
x Beagle boards and several NXP <a class=3D"not-doclink" href=3D"http://i.M=
X" linkid=3D"TVCDL9bqzn" target=3D"_blank" rel=3D"noopener noreferrer" styl=
e=3D"transition: color 0.3s ease 0s; cursor: pointer; text-decoration: none=
; color: rgb(20, 86, 240);">i.MX</a>&nbsp;EVK defconfigs default to "bootfl=
ow scan -lb", the apple_m1 (Asahi Linux) defconfig defaults to "bootflow sc=
an -b", and the classic distro_bootcmd pattern used by much vendor firmware=
 runs "source ${scriptaddr}". In the firmware samples we audited (OpenWrt N=
anoPi R5S, OpenWrt sunxi, Radxa ROCK 5B SPI), none enforce required=3D"conf=
" configuration signatures today (a limited sample, not a survey), so the b=
ypass activates for builds that do.</div></div><div data-zone-id=3D"0" data=
-line-index=3D"33" data-line=3D"true" style=3D"margin-top: 4px; margin-bott=
om: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><b=
r></div></div><div data-zone-id=3D"0" data-line-index=3D"34" data-line=3D"t=
rue" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div =
dir=3D"auto" style=3D"font-size: 14px;">Suggested fix</div></div><div data-=
zone-id=3D"0" data-line-index=3D"35" data-line=3D"true" style=3D"margin-top=
: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"fo=
nt-size: 14px;"><br></div></div><div data-zone-id=3D"0" data-line-index=3D"=
36" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-h=
eight: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">- When verificati=
on is enabled, both fallback entries (the default configuration found but w=
ith no "script" property, and no default configuration found) should fail c=
losed instead of falling back to an unsigned /images/default image (the fal=
lback predates configuration signatures and was never signature-aware).</di=
v></div><div data-zone-id=3D"0" data-line-index=3D"37" data-line=3D"true" s=
tyle=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D=
"auto" style=3D"font-size: 14px;">- Alternatively, restrict the fallback to=
 images covered by the node set protected by the configuration signature.</=
div></div><div data-zone-id=3D"0" data-line-index=3D"38" data-line=3D"true"=
 style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=
=3D"auto" style=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"0=
" data-line-index=3D"39" data-line=3D"true" style=3D"margin-top: 4px; margi=
n-bottom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14p=
x;">Exploit availability</div></div><div data-zone-id=3D"0" data-line-index=
=3D"40" data-line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; li=
ne-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;"><br></div></d=
iv><div data-zone-id=3D"0" data-line-index=3D"41" data-line=3D"true" style=
=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"aut=
o" style=3D"font-size: 14px;">We have a working, end-to-end-verified exploi=
t for this bug, on the fixed source 0x44000000 boot path, using test binari=
es built from a tree at the pinned commit 1f8da958b8a with only test-harnes=
s changes (no vulnerability fixes); the bootmeth_script entry reaches the s=
ame image_locate_script(..., NULL, NULL) call by code inspection. Since thi=
s mail is going to the public mailing list, we are not including the exploi=
t material in it for now: for ethical considerations we do not publish work=
ing exploits for unfixed bugs ahead of the fixes, and we plan to publish th=
e full material once a fix is merged. In the meantime, if any maintainer wo=
uld like to verify or review it, we are happy to provide it privately.</div=
></div><div data-zone-id=3D"0" data-line-index=3D"42" data-line=3D"true" st=
yle=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;"><div dir=3D"=
auto" style=3D"font-size: 14px;"><br></div></div><div data-zone-id=3D"0" da=
ta-line-index=3D"43" data-line=3D"true" style=3D"margin-top: 4px; margin-bo=
ttom: 4px; line-height: 1.6;"><div dir=3D"auto" style=3D"font-size: 14px;">=
Thanks,</div></div><div data-zone-id=3D"0" data-line-index=3D"44" data-line=
=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.6;">=
<div dir=3D"auto" style=3D"font-size: 14px;">Chengxi Chen, Tong Liu from St=
epFun</div></div></div><div id=3D"editor_version_1.26.4_6n1wRcJK" style=3D"=
word-break:break-word;"><div data-zone-id=3D"0" data-line-index=3D"0" data-=
line=3D"true" style=3D"margin-top: 4px; margin-bottom: 4px; line-height: 1.=
6;"><div style=3D"text-align: center;"><span style=3D"color: rgb(143, 149, =
158);">--------------------------------------------------------------------=
---------------------------------------------------------------------------=
--- </span>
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
--2208e332485306593ff89f0fe111a39da16ccf045457e28f6aaf630ed3cf--
