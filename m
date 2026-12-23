Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561C1606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 14:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bUYQbil7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qflS95Sm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 25A9B40AF0;
	Wed, 23 Dec 2026 14:46:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hgu74YgoE_Jk; Wed, 23 Dec 2026 14:46:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5ECF040B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798037173;
	b=HbVi06vvnpJJFFne9DDaXuHWyElRqL6kSbugA/JfGPEBjsaeDv6UNSFFo8PcSFGUIJDL
	 DMyZTjvYQccV+Q6D8irONgqAG/yThj6McubpPkLzc7JAzcw601+KOUDe0iTmY5mt4ZBiu
	 RXuEeuFbtbGBJxFtZahGLIonRUdjC3IFceEM8dVJnhDeITjlia59NlDHURycuS6k9nyUk
	 paCgOvLytVDAznYfblo4NV9GMfmGtt0a2vpRS/EHXRYkirA/ueNy1TrPFdvTuQUlY3OKB
	 qPu7Bc9Crp527OguEc0bUlPyOL2VmfIL3OYvFcTTY6ktbKnPFtCSnbEu7AHmXLHIs1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798037173;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Cmr0WQ+iWYb4JluVPj6uDBIZlGRmQ4OsmMsr0r/dKe4=;
	b=CFfby1xzkXkjyQ2YxAiRb19abyaZevM8TBeYxc+YdWUZl7NXtYMZPs92TVkF1yxG1GEg
	 uOEUiT4eB0RkgotSX6yNuD5e74hQD7frNI0ZfJD7OYfda5RzUJE1Dfymqdpwaa4aY0fXE
	 0aSp5p/45dAICZt/4hYOYTlN/Xuy3pGe7PEXFPQcsNAybKxIZ5+6EvRczWo+Dp7xFx7gT
	 QMSWQdJaQTy8svXBeep423o9FQGwWYDd0ZWshHZ0mrKgeesjbBZjqulZQhIcfWPJ154FX
	 sHEfXdf0l4B0wDIA2Dn5ygH/eX0p3dEPvQBxUyBAzNvvtHfP4L+KXU5fyZbj3OhKp4A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798037173;
	bh=Cmr0WQ+iWYb4JluVPj6uDBIZlGRmQ4OsmMsr0r/dKe4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bUYQbil7+hcrtUwxv5Ap5dRJefh/xg8e2JMT8FWj1NMh9Jqrch/SGwY7fxgZU0/wR
	 fL3QaOdpeGfeLGx/yWA+6ESviXGjgRRkGQf827t1uBXQpdSaLO++gQDK8UsJD7j3W0
	 lLZweY9MUhu5iiAsO2PEA/bybBhZT+LEgks25mN2GlVCdmbH+C++6BL4Jf4ZeGqlYl
	 KCgTx9iMiwsap4K5ye1XovUj6Yf5ljEv6G+6+Dy63BE23c7pi1s1jiW45d7/Bd2Tqx
	 yZHn0bdrR+5pcadnR8jmLX9z08vcAmvufXeOBstiiWvkC/2NAqb8PjEf9xumIMGKiI
	 pPIrAMIDbNIdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5ECF040B38;
	Wed, 23 Dec 2026 14:46:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id F402C1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:13:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D9D82403D9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:13:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OfO7ZMxgPDAH for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 14:13:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2157640198
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qflS95Sm
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2157640198
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 14:13:15 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so1417192f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798035194; x=1798639994;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Cmr0WQ+iWYb4JluVPj6uDBIZlGRmQ4OsmMsr0r/dKe4=;
 b=qflS95Sm3euJMNCVLBIUqQF2Di8U7XkzCGroy3EvCeEpZtNvWznyarlpC4cR+9bJXQ
 ln7h1urd/W8sa1nO0+wrj991ZJcKx1b5aUr2ZU2+Balhzl20iE22dRdE7SygE4uDUKd0
 SmKPeDk+BvtdnlXzEfssB16lZt+eLT93ay5SzKNZ3Kip8krgm1eZO5XysUldeyqkKjJZ
 sRwE6sM6Ob1tIb9tiGfd2rq6IIByoU0jUJGHHCmEWOqwU0BCFbuC7Gi0Mflet9Fm7Rrm
 2h47OH7HiW88OG0ezUVBtk51xBTwBXMJ2TcIL7E/rjBFbuNrmgnoqTAsGGYFUeZ14j4d
 KQrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798035194; x=1798639994;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Cmr0WQ+iWYb4JluVPj6uDBIZlGRmQ4OsmMsr0r/dKe4=;
 b=mPfKJO8hbvMHRaVwHTiJ5m6ZxqRD/wVmgL2vMXOl2ix4WPhUwqp8GA/Oabp58Q4x/y
 C1dQFdHykeCGGGzwQlC9kJTlExLkzdbAlE7e4wpN0d4c2YFeoLz82XFxTkcIyEmXs8G5
 4+ZZl0sAIh6Sk4P8XT01HQWAcbK5S8ydqvUV224qCL/qsA84wOZqGEuqBgizkaOImzww
 O+EmkoGajBP1bqh8XAiw7kT7dGpG/43dUhZ1tTsXb8tPPEzUuPkD/RYXjikWTpG5TQwN
 b1jJiQk7/rc2a48KSOCydleGANKyw6+1LRhmiXdp2zAkg1pK9p4aKIr1fid0xEWnJqin
 9qDw==
X-Gm-Message-State: AB4q+uHYI3EK0brTuR0xVYDsx21DvsBq64yzcVXr61/EHormKffIDwb9
 TMX9JeIfrbTcduJz6aqzkdj9ZN6fHewlKFHJVEOjac8mhfK1QfK30uEJ
X-Gm-Gg: AZFdTZdynv/2MFa/LPrZXpZT+6FfQ6fc3JOAUupfrsdz1LrbqZxWCIEjFU7J7Fi12oe
 nsTXgj06bh8Y/hn6wF6LVztdb0ypUOkNRGomKmtlBNiDcAVlO0049sF3j9gpcac5fxjBU3/YaGA
 z3hfS5I/FWMgFr60evtRw271tyupnxq17UdalYa9vvbxv+7oX/hxcoly2Nm52Lzb5Cdw+REndIA
 aPdR3H1RQFzHHD0irXwm4U1RTZph72HqvmQm6pr9yZn+RU0FKgBHQAc/XofMbFSQow/zxEyFA+f
 g7hmtOmGfoI+CPKtkkxhUO83NjhHlBlJoMjMQh86pzDdAeUNjCQ5oOVBs2/aTsMQ5p+ZWL7h94r
 EzRxumCGeaJotURMyXqGmW6uqxVIEuedEgArLs1UbChE6i4t+ccyNtc0WzamyvAG2qLXYp+D/BQ
 2sSwL0veCF73czHB52Gdvm0WyP/7dMfl4FvdxIx+BRFmopFTVH/mIsboJN0TrhX7sAdri0CeCh/
 j8C3z47CKJS2B/u5P2bUHSlfealw1ak/g0xJJbjWekpg/2Pef8QBAPCO5X7XmNTfJyJ+fWgh6xF
 i0H6df74Zi7G3rimJ0uo4yly6mH/21oyCDPP2XoeuvlyqLUtFesB2E3/O/m0jWuWhShoNpeE+6B
 WgPN6DPekyPbmnOEG9ecyVjVHd/LZ35+lZbAF4DT8qJ5oJP8KuIxSA97FGD+TblAh
X-Received: by 2002:a05:6000:d8c:b0:491:6a7:b4ac with SMTP id
 ffacd0b85a97d-4f00e1d8e8bmr7732708f8f.56.1798035193618; 
 Wed, 23 Dec 2026 06:13:13 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm26641077f8f.38.2026.12.23.06.13.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:13:13 -0800 (PST)
Date: Wed, 23 Dec 2026 15:13:11 +0100
From: Leo DENIEUL <leo.denieul.yoshino@gmail.com>
To: Quentin Schulz <foss+uboot@0leil.net>
Cc: u-boot@lists.u-boot-project.org,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>, Eddie Kovsky <ekovsky@redhat.com>,
 Suraj Kakade <suraj.hanumantkakade@amd.com>, Yao Zi <me@ziyao.cc>,
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Johannes Schneider <johannes.schneider@leica-geosystems.com>,
 Konrad =?iso-8859-1?Q?Vit=E9?= <konrad.vite@cherry.de>,
 Vincent Jardin <vjardin@free.fr>
Subject: Re: [PATCH next RFC 0/7] rsa: add support for OpenSSL providers
Message-ID: <ayvW900z4kg98Gkb@leo-ThinkPad-P16s-Gen-4-AMD>
References: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
X-Mailman-Approved-At: Wed, 23 Dec 2026 14:46:11 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Quentin, all,

(Resending with the list in Cc: my reply of yesterday went to Quentin
only, sorry. One addition at the end, about plain openssl.)

I tested this series on a bare-metal (no container) Ubuntu 26.04.1
x86_64 machine, using your openssl-providers branch at edd89747cd9 and
the test script from this cover letter, without the podman parts
(ENGINE=1, PROVIDER=1).

Versions:
  openssl          3.5.5-1ubuntu3.8
  pkcs11-provider  1.2.0-1
  softhsm2         2.6.1-3
  p11-kit          0.26.2-2
  libengine-pkcs11-openssl 0.4.18-1

Results:
- test/py (test_vboot, test_fit, test_fit_auto_signed,
  test_fit_verity_sign): 45 passed.
- binman: all listed tests pass, including testFitSignProviderSimple,
  except:
    testFitSignEngineNotSupp         skipped (expected with ENGINE=1)
    testFitSignPKCS11ProviderObject  ERROR
    testFitSignPKCS11ProviderSimple  ERROR

Both errors are the fdt_add_pubkey segfault you mention for Ubuntu
26.04, so I can confirm it also happens outside a container:

  ValueError: Error -11 running 'fdt_add_pubkey -a sha256,rsa4096
  -k pkcs11: -n test_key -r conf /tmp/binman.r75dbmm5/pubkey.dtb'

Kernel log:

  fdt_add_pubkey[148891]: segfault at 8 ip 00007b77e2526ec6 sp
  00007ffe59113200 error 4 in libsofthsm2.so[99ec6,7b77e24a2000+a1000]

I reproduced it by hand, following the steps of
_testFitSignPKCS11Provider (SoftHSM token, imported RSA4096 key,
OPENSSL_CONF=tools/binman/test/fit/openssl_provider.conf), and ran
fdt_add_pubkey under gdb:

  Program received signal SIGSEGV, Segmentation fault.
  #0  0x00007ffff71d8ec6 in ?? () from /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so
  #1  0x00007ffff71885f4 in ?? () from /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so
  #2  0x00007ffff7166de0 in C_CloseSession () from /usr/lib/x86_64-linux-gnu/softhsm/libsofthsm2.so
  #3  0x00007ffff728e49f in ?? () from /usr/lib/x86_64-linux-gnu/p11-kit-proxy.so
  #4  0x00007ffff726ac6e in ?? () from /usr/lib/x86_64-linux-gnu/p11-kit-proxy.so
  #5  0x00007ffff76e0452 in ?? () from /usr/lib/x86_64-linux-gnu/ossl-modules/pkcs11.so
  [...]
  #15 0x00007ffff7a60f46 in OPENSSL_cleanup () from /usr/lib/x86_64-linux-gnu/libcrypto.so.3
  #16 0x00007ffff74485e1 in __run_exit_handlers (status=0, ...) at ./stdlib/exit.c:118
  #17 0x00007ffff74486be in __GI_exit (status=<optimized out>) at ./stdlib/exit.c:148
  #18 0x0000555555560ed0 in main ()

So the segfault is located in libsofthsm2.so (C_CloseSession), called
from OPENSSL_cleanup() at exit, after main() called exit(0). The
resulting DTB is complete: it contains the key-test_key node with the
expected algo, required and rsa,* properties.

The crash is not specific to this series: with the same SoftHSM token
and openssl_provider.conf, the distribution's openssl binary crashes
the same way at exit:

  $ openssl pkey -in 'pkcs11:object=test_key;type=public' -pubin -pubout -out pub.pem
  Segmentation fault (core dumped)

The backtrace is the same as with fdt_add_pubkey (exit ->
OPENSSL_cleanup -> pkcs11.so -> p11-kit-proxy.so -> C_CloseSession in
libsofthsm2.so), and pub.pem is written correctly before the crash.

So this looks like an issue between softhsm2 2.6.1-3, p11-kit 0.26.2-2
and pkcs11-provider 1.2.0-1 on Ubuntu 26.04, not in the patches.

I can send the full logs or run more tests on this setup (for example
with debug symbols) if that helps.

Thanks,
Leo Denieul
