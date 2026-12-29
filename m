Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA2F606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 18:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Hqyjis//;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev header.a=rsa-sha256 header.s=mail header.b=I1klpbEc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=mad1.rp.oracleemaildelivery.com header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256 header.s=prod-mad-20220811 header.b=BPVo+x3T
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A18C606D9;
	Tue, 29 Dec 2026 18:21:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UtMJIIN9geNp; Tue, 29 Dec 2026 18:21:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 12F9A6069C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798568506;
	b=G2NdZstGGXggoLx8fbKfAfGGMqF+t6zgw3Hr6u6LDXc1ybueOnr41H+omX/9eIu5Fxko
	 bGL9+VzHlnChVgAr2fOkN+96UdguWNNFj/or2z0h3YVqildL7oaawX+xLCH7wmcETJ0i7
	 KoLk4lHp4BwYae2wXCwHmpptJUEOtEhOH/KUYzHVDJshBdMDksA9DlyjLZWricAbzrt3d
	 1w4FkM6VT1cwzk0ToUPweCL2zjbhqbGraUnWm4TvXEMzcpjtyo2hUKkI3HxVGnaf4IZj3
	 uNrRWpCIKdEBI8hLbVrwkZJ32LBRrrJVKN/A0ZWZt2Cm315Y9opQitZWDiACNWjJd/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798568506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:DKIM-Signature:Received:List-Unsubscribe-Post:From:To:
	 Cc:Subject:Date:Message-id:X-Mailer:In-reply-to:References:
	 MIME-version:Content-type:Content-transfer-encoding:Reporting-Meta:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=J702KowBGVr5ikdg/KwIzE3IjIiW3w6eHbutZh8wwCw=;
	b=lrscVoYNj+hWPPFUV8p3+lzOm20RFL4D8Jj8JVKS5vo3qvP/9G5DMfhg6wwqv9S6BZdF
	 dKz9iotpruapKgRVdEDPE5qqVeri1yj5M97MrFxJBlX0NTO68fa70dUP6cXtiBhMUjmwP
	 BOYJE16NXZSiDHVFW9skvhwKmaPZSNSzscOW1YQnn4AsAhAo6euaQ83SCf5b2Q+9CBKPy
	 HVRSdcr3frOp9NK6m7Fmf6cSybbLKb4K5zR50Z4Gn4YFztmf4aLfgLXThDyDO4alOU9oW
	 QwrAZjy46I4808LjGDNi3l2seVWuIO0aCq/NO1HPWk5NIXIJlkuihSPOZ38Ebw1mIIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798568506;
	bh=J702KowBGVr5ikdg/KwIzE3IjIiW3w6eHbutZh8wwCw=;
	h=From:To:Cc:Subject:Date:In-reply-to:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Hqyjis//wvKZ6+/rPwMlBR1ETuMPgveHDEdb2s0+997wPxY+FBSU0WBQd4S/BsH+s
	 EhmFjgPErI08hfbvQTlfufebzxAZqXrlJNozQNsomCylb3TEuWP5Zu+BeoxWqESJnh
	 4IQybfep7mbNJUAc+8lowDbOSFcU89qD+hblMC1sFledRUfqfLMsftyHfkdh7Mb4WF
	 z8RY+c1ZsU64sWtl+0xcFDIizTpD4NLQIc8zZRLyUPYanaNm4qzYC2XmA8ClttiaEK
	 RfvB0tLVL4dz0VGaUao6+WuqVZ39tNgkxJKbzAPlmtljZKqSRRrFcnVZq0ddd6dcrD
	 J6GGhmNcXXhVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 12F9A6069C;
	Tue, 29 Dec 2026 18:21:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DC2343
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0415F403F4
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yhO0ZwDTisBb for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 18:05:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7E6A940318
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=155.248.140.127
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=155.248.140.127;
 helo=aee248adj127.mad1.oracleemaildelivery.com;
 envelope-from=bounces+u-boot=lists.u-boot-project.org@mad1.rp.oracleemaildelivery.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=alegon.dev
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=alegon.dev header.i=@alegon.dev
 header.a=rsa-sha256 header.s=mail header.b=I1klpbEc; 
 dkim=pass (2048-bit key,
 unprotected) header.d=mad1.rp.oracleemaildelivery.com
 header.i=@mad1.rp.oracleemaildelivery.com header.a=rsa-sha256
 header.s=prod-mad-20220811 header.b=BPVo+x3T
Received: from aee248adj127.mad1.oracleemaildelivery.com
 (aee248adj127.mad1.oracleemaildelivery.com [155.248.140.127])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7E6A940318
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 18:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=mail; d=alegon.dev;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=J702KowBGVr5ikdg/KwIzE3IjIiW3w6eHbutZh8wwCw=;
 b=I1klpbEc2DQB5gecp1IbkPZ0rA9h5q9kDk2Jv+5w+rRf2cCr6DXWDvSogSRcR2/rRdhvEbRJseqF
 NwWQDDhxbWSYsIkFat+1go/kidHfl5gvcJhXmu0YMA+oboC5N6BmzGrBaokxrM9cuq1rCmfqagE5
 H99jYp39LsvZzlbFlA4UqmWBg59TvlEDxSh3ewFqg2cLz4epifjwGBmwVrEcpyFWFx218Zn+H2lK
 uihWdIIDfT/27Ak2PEEAOhMs1ZSIwCWZUW9sDv30yOmZCtHRn/Pb8kOGMFBUgDcBkuuPKRZQ/JVG
 XECXW8P1zfv5kSdpu/L5cj6zC0OQXhWZ3gXq9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=prod-mad-20220811;
 d=mad1.rp.oracleemaildelivery.com;
 h=Date:To:From:Subject:Message-Id:MIME-Version:Sender:List-Unsubscribe:List-Unsubscribe-Post;
 bh=J702KowBGVr5ikdg/KwIzE3IjIiW3w6eHbutZh8wwCw=;
 b=BPVo+x3T7iQ5YZdGAkC6TQr5sCg8l2K/zLs/yJUfolWvEoScz9KOGe8lvbOhrC1uNToe79bRmT0p
 MPDgD/jexdZET+vBHe3NQ0xdpnDDyKFB4q78+zLNsqntbHqfap5x7PeTMdu7SANUmXJf6WdHVp/y
 ytwSuIoB3T3VH80yCUV0EIeRoe/COnaeGymEJsH4Cv+PIDAk2cvfAodwWaqroVP0EG6WuinrB6Dl
 QLI95+CMUm9iHWuEUVSs2cMGJVZGJchKBgr+LoJcb2Kokz+hd7b2Rkkioi6Czwn/SqhW8BTWADPf
 sedS6Alg5BBOtCrTHXb2u7z2AS6ET7tzTKrCqw==
Received: by omta-ad1-fd1-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com
 (Oracle Communications Messaging Server 8.1.0.1.20261204 64bit (built Dec  4
 2026)) with ESMTPS id
 <0TQT1DH8IJL0AM20@omta-ad1-fd1-1401-eu-madrid-1.omtaad1.vcndpmad.oraclevcn.com>
 for
 u-boot@lists.u-boot-project.org; Tue, 29 Dec 2026 18:05:24 +0000 (GMT)
List-Unsubscribe-Post: List-Unsubscribe=One-Click
From: =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>,	Sughosh Ganu <sughosh.ganu@arm.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 =?UTF-8?q?Alejandro=20Gonz=C3=A1lez?= <me@alegon.dev>
Subject: [PATCH 1/4] Squashed 'lib/jitterentropy/external/jitterentropy/'
 content from commit e783cf1c450
Date: Tue, 29 Dec 2026 19:04:58 +0100
Message-id: <20261229180504.3182337-2-me@alegon.dev>
X-Mailer: git-send-email 2.55.0
In-reply-to: <20261229180504.3182337-1-me@alegon.dev>
References: <20261229180504.3182337-1-me@alegon.dev>
X-Archived-By: <archiver.kernel.org>
MIME-version: 1.0
Content-type: text/plain; charset=UTF-8
Content-transfer-encoding: 8bit
Reporting-Meta: AAHglszwlhcB1fdDkqKEn4dwpidp3DXAJyoBSbr2PyW1Z4w/oRXhzp7D9nSK/I55
 yCIrJhxs4vhCJi2G3efD1YVeZgAhYjXOb5tl7CFrcLf1/ch8bAivkSoOxAZr8tgS
 iiis5fPJqONhLiDqbMnVI1ynaf/eZBgEAGpQIctz69ZzWkGZsHIsU69AHlknxskI
 d4fvzf5gO/FXd/QUPJHM1Yf3BcYffgQ0cNkSWDesXRsMHiSBB5kCtklfuIr69jeh
 nwnO90HTWnlOfdopOm1g+Jv1EuTlCQKC4dEuEYx6cTsBpXoz8D203qtK6jwR8rp/
 GOzdOv8J5HLp6MgMwBs3cu4CM1ySHgdv7w25XgbRsxA5QYccruwLRwmvDmfA/zJe
 3s99qO1Bs7b1frpi7oV/lLRnXPW6eBWB+dKPVGof4xY3gc6Iz/boqdrR2tq7
X-Mailman-Approved-At: Tue, 29 Dec 2026 18:21:43 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>

git-subtree-dir: lib/jitterentropy/external/jitterentropy
git-subtree-split: e783cf1c450bce4d72f95c9f9c84546a6094976a
---
 .gitignore                                    |    7 +
 CHANGES.md                                    |  155 +++
 CMakeLists.txt                                |  212 ++++
 LICENSE                                       |   34 +
 LICENSE.bsd                                   |   26 +
 LICENSE.gplv2                                 |  340 ++++++
 Makefile                                      |  113 ++
 README.md                                     |  201 ++++
 SECURITY.md                                   |   21 +
 arch/android/Android.mk                       |   34 +
 arch/android/AndroidManifest.xml              |   19 +
 arch/android/README                           |   14 +
 arch/jitterentropy-base-power.h               |  158 +++
 arch/jitterentropy-base-s390.h                |  185 +++
 arch/jitterentropy-base-windows.h             |  328 ++++++
 arch/jitterentropy-base-x86.h                 |  161 +++
 cmake/jitterentropy.pc.in                     |   14 +
 cmake/jitterentropyConfig.cmake.in            |    5 +
 doc/README                                    |    1 +
 doc/jitterentropy.3                           |  350 ++++++
 jitterentropy-base-user.h                     |  658 +++++++++++
 jitterentropy.h                               |  303 +++++
 src/jitterentropy-base.c                      | 1015 +++++++++++++++++
 src/jitterentropy-base.h                      |   38 +
 src/jitterentropy-gcd.c                       |  186 +++
 src/jitterentropy-gcd.h                       |   49 +
 src/jitterentropy-health.c                    |  766 +++++++++++++
 src/jitterentropy-health.h                    |   92 ++
 src/jitterentropy-internal.h                  |  419 +++++++
 src/jitterentropy-noise.c                     |  627 ++++++++++
 src/jitterentropy-noise.h                     |   46 +
 src/jitterentropy-sha3.c                      |  604 ++++++++++
 src/jitterentropy-sha3.h                      |   84 ++
 src/jitterentropy-status.c                    |  154 +++
 src/jitterentropy-timer.c                     |  296 +++++
 src/jitterentropy-timer.h                     |   92 ++
 tests/README.md                               |   10 +
 tests/gcd/CMakeLists.txt                      |    4 +
 tests/gcd/Makefile                            |  194 ++++
 tests/gcd/gcd.c                               |   72 ++
 tests/raw-entropy/README.md                   |  245 ++++
 .../recording_restart_kernelspace/README.md   |   22 +
 .../boottime_test_record.service              |   13 +
 .../boottime_test_record.sh                   |  111 ++
 .../recording_restart_kernelspace/install.sh  |   20 +
 .../recording_runtime_kernelspace/LICENSE     |   33 +
 .../recording_runtime_kernelspace/LICENSE.bsd |   26 +
 .../LICENSE.gplv2                             |  340 ++++++
 .../recording_runtime_kernelspace/README.md   |   31 +
 .../attic/Makefile.foldtime                   |   31 +
 .../attic/Makefile.lfsrtime                   |   31 +
 .../attic/README.md                           |   68 ++
 .../attic/invoke_testing.sh                   |   78 ++
 .../attic/jitterentropy-foldtime.c            |  203 ++++
 .../attic/jitterentropy-lfsrtime.c            |  232 ++++
 .../getrawentropy.c                           |  173 +++
 .../recording_userspace/CMakeLists.txt        |   29 +
 tests/raw-entropy/recording_userspace/LICENSE |   33 +
 .../recording_userspace/LICENSE.bsd           |   26 +
 .../recording_userspace/LICENSE.gplv2         |  340 ++++++
 .../recording_userspace/Makefile.hashtime     |   58 +
 .../recording_userspace/Makefile.osr          |   49 +
 .../recording_userspace/Makefile.rng          |   51 +
 .../raw-entropy/recording_userspace/README.md |  154 +++
 .../recording_userspace/invoke_testing.sh     |    8 +
 .../invoke_testing_fips.sh                    |    8 +
 .../invoke_testing_hashloop.sh                |   45 +
 .../invoke_testing_helper.sh                  |  174 +++
 .../invoke_testing_memloop.sh                 |   70 ++
 .../invoke_testing_ntg1.sh                    |   13 +
 .../recording_userspace/jitterentropy         |    1 +
 .../jitterentropy-hashtime.c                  |  453 ++++++++
 .../recording_userspace/jitterentropy-osr.c   |  405 +++++++
 .../recording_userspace/jitterentropy-rng.c   |  247 ++++
 tests/raw-entropy/validation-restart/Makefile |   31 +
 .../raw-entropy/validation-restart/README.md  |   67 ++
 .../validation-restart/analyze_options.sh     |  118 ++
 .../validation-restart/extractlsb.c           |  221 ++++
 .../validation-restart/processdata.sh         |   26 +
 .../validation-restart/processdata_helper.sh  |  159 +++
 .../validation-restart/processdata_ntg1.sh    |   55 +
 .../validation-runtime/CMakeLists.txt         |    4 +
 tests/raw-entropy/validation-runtime/Makefile |   31 +
 .../raw-entropy/validation-runtime/README.md  |  248 ++++
 .../validation-runtime/analyze_options.sh     |  116 ++
 .../draw_graph_analyze_options.r              |   41 +
 .../validation-runtime/extractlsb.c           |  229 ++++
 .../validation-runtime/processdata.sh         |   23 +
 .../validation-runtime/processdata_hashloop.r |   55 +
 .../processdata_hashloop.sh                   |   71 ++
 .../validation-runtime/processdata_helper.sh  |  145 +++
 .../validation-runtime/processdata_memloop.r  |   67 ++
 .../validation-runtime/processdata_memloop.sh |   71 ++
 .../processdata_minentropy.r                  |   37 +
 .../validation-runtime/processdata_ntg1.sh    |   23 +
 95 files changed, 13746 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 CHANGES.md
 create mode 100644 CMakeLists.txt
 create mode 100644 LICENSE
 create mode 100644 LICENSE.bsd
 create mode 100644 LICENSE.gplv2
 create mode 100644 Makefile
 create mode 100644 README.md
 create mode 100644 SECURITY.md
 create mode 100644 arch/android/Android.mk
 create mode 100644 arch/android/AndroidManifest.xml
 create mode 100644 arch/android/README
 create mode 100644 arch/jitterentropy-base-power.h
 create mode 100644 arch/jitterentropy-base-s390.h
 create mode 100644 arch/jitterentropy-base-windows.h
 create mode 100644 arch/jitterentropy-base-x86.h
 create mode 100644 cmake/jitterentropy.pc.in
 create mode 100644 cmake/jitterentropyConfig.cmake.in
 create mode 100644 doc/README
 create mode 100644 doc/jitterentropy.3
 create mode 100644 jitterentropy-base-user.h
 create mode 100644 jitterentropy.h
 create mode 100644 src/jitterentropy-base.c
 create mode 100644 src/jitterentropy-base.h
 create mode 100644 src/jitterentropy-gcd.c
 create mode 100644 src/jitterentropy-gcd.h
 create mode 100644 src/jitterentropy-health.c
 create mode 100644 src/jitterentropy-health.h
 create mode 100644 src/jitterentropy-internal.h
 create mode 100644 src/jitterentropy-noise.c
 create mode 100644 src/jitterentropy-noise.h
 create mode 100644 src/jitterentropy-sha3.c
 create mode 100644 src/jitterentropy-sha3.h
 create mode 100644 src/jitterentropy-status.c
 create mode 100644 src/jitterentropy-timer.c
 create mode 100644 src/jitterentropy-timer.h
 create mode 100644 tests/README.md
 create mode 100644 tests/gcd/CMakeLists.txt
 create mode 100644 tests/gcd/Makefile
 create mode 100644 tests/gcd/gcd.c
 create mode 100644 tests/raw-entropy/README.md
 create mode 100644 tests/raw-entropy/recording_restart_kernelspace/README.md
 create mode 100644 tests/raw-entropy/recording_restart_kernelspace/boottime_test_record.service
 create mode 100755 tests/raw-entropy/recording_restart_kernelspace/boottime_test_record.sh
 create mode 100755 tests/raw-entropy/recording_restart_kernelspace/install.sh
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/LICENSE
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/LICENSE.bsd
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/LICENSE.gplv2
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/README.md
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/attic/Makefile.foldtime
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/attic/Makefile.lfsrtime
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/attic/README.md
 create mode 100755 tests/raw-entropy/recording_runtime_kernelspace/attic/invoke_testing.sh
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/attic/jitterentropy-foldtime.c
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/attic/jitterentropy-lfsrtime.c
 create mode 100644 tests/raw-entropy/recording_runtime_kernelspace/getrawentropy.c
 create mode 100644 tests/raw-entropy/recording_userspace/CMakeLists.txt
 create mode 100644 tests/raw-entropy/recording_userspace/LICENSE
 create mode 100644 tests/raw-entropy/recording_userspace/LICENSE.bsd
 create mode 100644 tests/raw-entropy/recording_userspace/LICENSE.gplv2
 create mode 100644 tests/raw-entropy/recording_userspace/Makefile.hashtime
 create mode 100644 tests/raw-entropy/recording_userspace/Makefile.osr
 create mode 100644 tests/raw-entropy/recording_userspace/Makefile.rng
 create mode 100644 tests/raw-entropy/recording_userspace/README.md
 create mode 100755 tests/raw-entropy/recording_userspace/invoke_testing.sh
 create mode 100755 tests/raw-entropy/recording_userspace/invoke_testing_fips.sh
 create mode 100755 tests/raw-entropy/recording_userspace/invoke_testing_hashloop.sh
 create mode 100644 tests/raw-entropy/recording_userspace/invoke_testing_helper.sh
 create mode 100755 tests/raw-entropy/recording_userspace/invoke_testing_memloop.sh
 create mode 100755 tests/raw-entropy/recording_userspace/invoke_testing_ntg1.sh
 create mode 120000 tests/raw-entropy/recording_userspace/jitterentropy
 create mode 100644 tests/raw-entropy/recording_userspace/jitterentropy-hashtime.c
 create mode 100644 tests/raw-entropy/recording_userspace/jitterentropy-osr.c
 create mode 100644 tests/raw-entropy/recording_userspace/jitterentropy-rng.c
 create mode 100644 tests/raw-entropy/validation-restart/Makefile
 create mode 100644 tests/raw-entropy/validation-restart/README.md
 create mode 100755 tests/raw-entropy/validation-restart/analyze_options.sh
 create mode 100644 tests/raw-entropy/validation-restart/extractlsb.c
 create mode 100755 tests/raw-entropy/validation-restart/processdata.sh
 create mode 100755 tests/raw-entropy/validation-restart/processdata_helper.sh
 create mode 100755 tests/raw-entropy/validation-restart/processdata_ntg1.sh
 create mode 100644 tests/raw-entropy/validation-runtime/CMakeLists.txt
 create mode 100644 tests/raw-entropy/validation-runtime/Makefile
 create mode 100644 tests/raw-entropy/validation-runtime/README.md
 create mode 100755 tests/raw-entropy/validation-runtime/analyze_options.sh
 create mode 100644 tests/raw-entropy/validation-runtime/draw_graph_analyze_options.r
 create mode 100644 tests/raw-entropy/validation-runtime/extractlsb.c
 create mode 100755 tests/raw-entropy/validation-runtime/processdata.sh
 create mode 100644 tests/raw-entropy/validation-runtime/processdata_hashloop.r
 create mode 100755 tests/raw-entropy/validation-runtime/processdata_hashloop.sh
 create mode 100644 tests/raw-entropy/validation-runtime/processdata_helper.sh
 create mode 100644 tests/raw-entropy/validation-runtime/processdata_memloop.r
 create mode 100755 tests/raw-entropy/validation-runtime/processdata_memloop.sh
 create mode 100644 tests/raw-entropy/validation-runtime/processdata_minentropy.r
 create mode 100755 tests/raw-entropy/validation-runtime/processdata_ntg1.sh

diff --git a/.gitignore b/.gitignore
new file mode 100644
index 00000000000..b9a193d3eff
--- /dev/null
+++ b/.gitignore
@@ -0,0 +1,7 @@
+SP800-90B_EntropyAssessment
+.kdev4
+*.kdev4
+build
+inst
+tests/raw-entropy/results-measurements/*.data
+/.vs
diff --git a/CHANGES.md b/CHANGES.md
new file mode 100644
index 00000000000..33230f47b1f
--- /dev/null
+++ b/CHANGES.md
@@ -0,0 +1,155 @@
+3.7.0
+ * Add secure memory implementation for Linux and {Net,Open,Free}BSD, MacOS and Windows
+ * Update supported CMake version to 3.10
+ * doc: use Doxygen-style comments
+ * NTG.1 compliance: Modify startup such that the memory access and SHA-3 loop are treated as independent noise sources which are sampled to collect at least 240 bits each before first block of random numbers is released
+ * Remove all code when JENT_CONF_DISABLE_LOOP_SHUFFLE is unset. This code is already discouraged for a long time. Now it is taken out for good.
+ * If cache size cannot be detected from base system (e.g. virtualization), use the requested memory size.
+ * Change the stuck test to always calculate the absolute values of the 2nd and 3rd discrete derivation of time.
+ * Replace SHA3-256 output generation with XDRBG-256
+ * Prune the jitterentropy.h header file of internal definitions and delcarations which are moved to src/jitterentropy-internal.h. With that, jitterentropy.h only contains the API. This modification does not alter the Jitter RNG behavior at all.
+ * Update secure storage memory implementation for libgcrypt and OpenSSL
+ * Add API jent_status
+
+3.6.3
+ * Correct time stamp processing on AIX
+ * Use high-resolution time stamp on Apple Silicon
+ * GCD power-up test: consider OSR
+
+3.6.2
+ * Fix RCT re-initialization in jent_read_entropy_safe (thanks to Joshua Hill for pointing this out)
+ * simplify test code
+ * improve keyword portability
+
+3.6.1
+ * Add more test code
+ * Add support for SunPRO compiler
+ * Fix compilation on OpenBSD by replacing sed with tr
+ * internal timer: Add support for Apple
+ * Various small fixes to compilation to imporve portability
+
+3.6.0
+ * Remove bi-modal behavior of conditioning function
+ * Make jent_read_entropy_safe safer by retrying the health test
+ * Move the version information to make them available at compile time
+
+3.5.0
+ * add distinction between intermittent and permanent health failure
+
+ * add compile time option to allow configuring a mask to reduce the size of
+   the time stamp used for the APT
+
+3.4.1
+ * add FIPS 140 hints to man page
+ * simplify the test tool to search for optimal configurations
+ * fix: jent_loop_shuffle: re-add setting the time that was lost with 3.4.0
+ * enhancement: add ARM64 assembler code to read high-res timer
+
+3.4.0
+ * enhancement: add API call jent_set_fips_failure_callback as requested by Daniel Ojalvo
+ * fix: Change the SHA-3 integration: The entropy pool is now a SHA-3 state.
+It is filled with the time delta containing entropy and auxiliary data that does not contain entropy using a SHA update operation. The auxiliary data is calculated by a SHA-3 hashing of some varying state data. The time delta that contains entropy is measured about the SHA-3 hasing of the auxiliary data. This satisfies FIPS 140-3 IG D.K resolutions 4, 6, and 8.
+ * enhancement: add CMake support by Andrew Hopkins
+
+3.3.1
+ * fix: bug fix in initialization logic by Vladis Dronov <vdronov@redhat.com>
+ * fix: use __asm__ instead of asm to suit the C11 standard
+
+3.3.0
+ * add jent_get_cachesize if _SC_LEVEL1_DCACHE_SIZE is not defined
+ * limit the memory buffer size allocated and allow caller to provide
+   the means to provide a limit, too
+ * fix: update man page
+ * update README explaining how to handle entropy shortfall to make it consistent with the current code base
+
+3.2.0
+ * fix: add API call jent_read_entropy_safe to header file
+ * enhancement: add jent_entropy_init_ex API call
+ * enhancement: call jent_entropy_init_ex automatically when jent_entropy_collector_alloc_internal detects that no self test has yet been performed
+ * test: provide jitterentropy-rng test tool allowing all options exported by the library to be invoked
+ * fix: re-add check of time_backwards in power-on test
+ * fix: silence static code analysis tool
+ * test: add test for GCD
+ * enhancement: add GCD selftest
+ * fix: simplify memory management for SHA-3
+ * enhancement: add random memory access (JENT_RANDOM_MEMACCESS)
+
+3.1.0
+ * Add link call to pthreads library as suggested by Mikhail Novosyolov
+ * Add ENTROPY_SAFETY_FACTOR to apply consideration of asymptotically reaching
+   full entropy following SP800-90C suggested by Joshua Hill
+ * Add test for finiding more entropy by changing the memory buffer size
+   used for the memory access loop
+ * Increase the memory buffer size to 512 kBytes per default based on
+   measurements on systems with low entropy.
+ * Add jent_ncpu() detecting the number of existing CPUs. Only when more than
+   one CPU is in the system, the internal timer thread is started.
+ * add GCD testing and analysis suggested by Joshua Hill
+ * add fixes to APT suggested by Joshua Hill
+ * add lag predictor health test suggested by Joshua Hill
+ * add jent_read_entropy_safe API call
+ * break up jitterentropy-base.c into various smaller code files
+
+3.0.2
+ * Small fixes suggested by Joshua Hill
+ * Update the invocation of SHA-3 invocation: each loop iteration defined by the loop shuffle is a self-contained SHA-3 operation. Therefore, the conditioning information is always *one* SHA-3 operation with different time duration.
+ * add JENT_CONF_DISABLE_LOOP_SHUFFLE config option allowing disabling of the shuffle operation
+ * Use -O0
+
+3.0.1
+ * on older GCC versions use -fstack-protector as suggested by Warszawski,
+   Diego
+ * prevent creating the internal timer thread if a high-res hardware timer is
+   found as reported by Lonnie Abelbeck
+
+3.0.0
+ * use RDTSC on x86 directly instead of clock_gettime
+ * use SHA-3 instead of LFSR
+ * add internal high-resolution timer support
+
+2.2.0
+ * SP800-90B compliance: Add RCT runtime health test
+ * SP800-90B compliance: Add Chi-Squared runtime health test as a replacement
+   for the adaptive proportion test
+ * SP800-90B compliance: Increase initial entropy test to 1024 rounds
+ * SP800-90B compliance: Invoke runtime health tests during initialization
+ * remove FIPS 140-2 continuous self test (RCT covers the requirement as per
+   FIPS 140-2 IG 9.8)
+ * SP800-90B compliance: Do not mix stuck time deltas into entropy pool
+
+2.1.2:
+ * Add static library compilation thanks to Neil Horman
+ * Initialize variable ec to satisfy valgrind as suggested by Steve Grubb
+ * Add cross-compilation support suggested by Lonnie Abelbeck
+
+2.1.1:
+ * Fix implementation of mathematical properties.
+
+2.1.0:
+ * Convert all __[u|s][32|64] into [uint|int][32|64]_t
+ * Remove all code protected by #if defined(__KERNEL__) && !defined(MODULE)
+ * Add JENT_PRIVATE_COMPILE: Enable flag during compile when
+   compiling a private copy of the Jitter RNG
+ * Remove unused statistical test code
+ * Add FIPS 140-2 continuous self test code
+ * threshold for init-time stuck test configurable with JENT_STUCK_INIT_THRES
+   during compile time
+
+2.0.1:
+ * Invcation of stuck test during initalization
+
+2.0.0:
+ * Replace the XOR folding of a time delta with an LFSR -- the use of an
+   LFSR is mathematically more sound for the argument to maintain entropy
+
+1.2.0:
+ * Use constant time operation of jent_stir_pool to prevent leaking
+   timing information about RNG.
+ * Make it compile on 32 bit archtectures
+
+1.1.0:
+ * start new numbering schema
+ * update processing of bit that is deemed holding no entropy by heuristic:
+   XOR it into pool without LSFR and bit rotation (reported and suggested
+   by Kevin Fowler <kevpfowler@gmail.com>)
+
diff --git a/CMakeLists.txt b/CMakeLists.txt
new file mode 100644
index 00000000000..7b0b81a96d8
--- /dev/null
+++ b/CMakeLists.txt
@@ -0,0 +1,212 @@
+cmake_minimum_required(VERSION 3.20)
+
+project(jitterentropy
+    LANGUAGES C
+    VERSION 3.7.0
+)
+set(CMAKE_C_STANDARD 11)
+
+include(CMakePackageConfigHelpers)
+include(GNUInstallDirs)
+
+option(STACK_PROTECTOR "Compile Jitter with stack protector enabled" ON)
+option(INTERNAL_TIMER "Compile Jitter with the internal thread based timer" ON)
+option(EXTERNAL_CRYPTO "Compile Jitter and use an external libcrypto, valid options are [AWSLC, OPENSSL, LIBGCRYPT]")
+option(AARCH64_NSTIME_REGISTER "Name of the register that should be used in jent_get_nstime function")
+option(ENABLE_SANITIZERS "Compile with address and undefined behavior sanitizers (only for development)" OFF)
+
+# CMake defines the variable MSVC to true automatically when building with MSVC, replicate that for other compilers
+if(CMAKE_C_COMPILER_ID MATCHES "Clang")
+    set(CLANG 1)
+elseif(CMAKE_C_COMPILER_ID MATCHES "GNU")
+    set(GCC 1)
+elseif(CMAKE_C_COMPILER_ID MATCHES "SunPro")
+    set(SUNPRO 1)
+endif()
+
+if(INTERNAL_TIMER)
+    list(APPEND JITTER_C_FLAGS -DJENT_CONF_ENABLE_INTERNAL_TIMER)
+endif()
+
+if(EXTERNAL_CRYPTO)
+    list(APPEND JITTER_C_FLAGS  -D${EXTERNAL_CRYPTO})
+endif()
+
+if(AARCH64_NSTIME_REGISTER)
+    list(APPEND JITTER_C_FLAGS -DAARCH64_NSTIME_REGISTER="${AARCH64_NSTIME_REGISTER}")
+endif()
+
+if(ENABLE_SANITIZERS)
+    add_compile_options(-fsanitize=address,undefined)
+    add_link_options(-fsanitize=address,undefined)
+endif()
+
+if(BUILD_SHARED_LIBS)
+  set(JITTER_PC_LIBS "-l${CMAKE_PROJECT_NAME}")
+  set(JITTER_PC_LIBS_PRIVATE "")
+else()
+  set(JITTER_PC_LIBS "")
+  set(JITTER_PC_LIBS_PRIVATE "-l${CMAKE_PROJECT_NAME}")
+endif()
+
+if(WIN32)
+    if(MSVC)
+        list(APPEND JITTER_C_FLAGS  /Od /W4 /DYNAMICBASE)
+    else()
+        list(APPEND JITTER_C_FLAGS  -fwrapv --param ssp-buffer-size=4 -fvisibility=hidden -Wcast-align
+        -Wmissing-field-initializers -Wshadow -Wswitch-enum -Wextra -Wall -pedantic -O0 -fwrapv -Wconversion)
+    endif()
+else()
+    list(APPEND JITTER_C_FLAGS  -fvisibility=hidden -Wcast-align -Wmissing-field-initializers -Wshadow -Wswitch-enum -Wextra -Wall -pedantic -O0 -Wconversion)
+
+    if(NOT APPLE)
+        if(SUNPRO)
+            list(APPEND JITTER_LINKER_FLAGS -Wl,-z,now)
+        else()
+            list(APPEND JITTER_LINKER_FLAGS -Wl,-z,now,-z,relro)
+        endif()
+    endif()
+    if((CMAKE_SYSTEM_NAME STREQUAL "FreeBSD") OR (CMAKE_SYSTEM_NAME STREQUAL "OpenBSD") OR (CMAKE_SYSTEM_NAME STREQUAL "NetBSD"))
+        list(APPEND JITTER_LINKER_FLAGS -pthread)
+    endif()
+    if(SUNPRO)
+        list(APPEND JITTER_C_FLAGS  -m64 -Kpic -errtags=yes -erroff=E_KW_IS_AN_EXTENSION_OF_ANSI,E_ASM_UNUSED_PARAM)
+    else()
+        list(APPEND JITTER_C_FLAGS  -fwrapv --param ssp-buffer-size=4 -fPIE -fPIC)
+    endif()
+
+    if ((NOT GCC) OR (GCC AND CMAKE_C_COMPILER_VERSION VERSION_GREATER "4.3"))
+        # -Wconversion was changed from GCC version 4.3. Prior it was meant as
+        # an aid in translating code from old C to modern C. It was not meant
+        # to help detect troublesome implicit conversions.
+        # https://gcc.gnu.org/wiki/NewWconversion.
+        set(JITTER_COMPILE_FLAGS "${JITTER_COMPILE_FLAGS} -Wconversion")
+    endif()
+endif()
+
+if(STACK_PROTECTOR)
+    if(GCC)
+        if(CMAKE_C_COMPILER_VERSION VERSION_GREATER "4.9.0")
+            list(APPEND JITTER_C_FLAGS -fstack-protector-strong)
+        else()
+            list(APPEND JITTER_C_FLAGS -fstack-protector-all)
+        endif()
+    elseif(CLANG)
+        list(APPEND JITTER_C_FLAGS -fstack-protector-strong)
+    endif()
+endif()
+
+file(GLOB JITTER_SRC "src/*.c")
+add_library(${PROJECT_NAME})
+target_sources(${PROJECT_NAME} PRIVATE ${JITTER_SRC})
+set_target_properties(${PROJECT_NAME} PROPERTIES PUBLIC_HEADER "jitterentropy.h;jitterentropy-base-user.h")
+target_compile_options(${PROJECT_NAME} PRIVATE ${JITTER_C_FLAGS})
+target_link_libraries(${PROJECT_NAME} PRIVATE ${JITTER_LINKER_FLAGS})
+install(
+    DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/arch
+    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
+    FILES_MATCHING PATTERN "*.h"
+)
+install(TARGETS ${PROJECT_NAME}
+    EXPORT jitterentropyTargets
+    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
+    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
+    INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
+    PUBLIC_HEADER DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
+)
+install(EXPORT jitterentropyTargets
+  FILE jitterentropyTargets.cmake
+  NAMESPACE jitterentropy::
+  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake
+)
+
+target_include_directories(${PROJECT_NAME} PUBLIC
+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/arch>
+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/src>)
+
+if(EXTERNAL_CRYPTO STREQUAL "AWSLC")
+    # This header is unique from OpenSSL
+    set(EXTERNAL_CRYPTO_HEADER "openssl/base.h")
+    set(EXTERNAL_CRYPTO_LIBRARY_NAME libcrypto)
+elseif(EXTERNAL_CRYPTO STREQUAL "OPENSSL")
+    set(EXTERNAL_CRYPTO_HEADER "openssl/crypto.h")
+    set(EXTERNAL_CRYPTO_LIBRARY_NAME libcrypto)
+elseif(EXTERNAL_CRYPTO STREQUAL "LIBGCRYPT")
+    set(EXTERNAL_CRYPTO_HEADER "gcrypt.h")
+    set(EXTERNAL_CRYPTO_LIBRARY_NAME libgcrypt)
+elseif(NOT EXTERNAL_CRYPTO)
+    message(STATUS "Using internal functions for everything")
+else()
+    message(FATAL_ERROR "Unknown EXTERNAL_CRYPTO option ${EXTERNAL_CRYPTO}")
+endif()
+
+if(EXTERNAL_CRYPTO)
+    find_path(LIBCRYPTO_INCLUDE_DIR
+            NAMES "${EXTERNAL_CRYPTO_HEADER}"
+            PATH_SUFFIXES include
+            )
+    message(STATUS "Found external crypto headers at ${LIBCRYPTO_INCLUDE_DIR}")
+    target_include_directories(${PROJECT_NAME} PUBLIC ${LIBCRYPTO_INCLUDE_DIR})
+    if(BUILD_SHARED_LIBS)
+        find_library(LIBCRYPTO_LIBRARY
+                NAMES "${EXTERNAL_CRYPTO_LIBRARY_NAME}.so" "${EXTERNAL_CRYPTO_LIBRARY_NAME}.dylib" "${EXTERNAL_CRYPTO_LIBRARY_NAME}.dll"
+                HINTS "${CMAKE_INSTALL_PREFIX}"
+                PATH_SUFFIXES build/crypto build lib64 lib
+                )
+        set(JITTER_PC_REQUIRES "${EXTERNAL_CRYPTO_LIBRARY_NAME}")
+    else()
+        find_library(LIBCRYPTO_LIBRARY
+                NAMES "${EXTERNAL_CRYPTO_LIBRARY_NAME}.a" "${EXTERNAL_CRYPTO_LIBRARY_NAME}.lib"
+                HINTS "${CMAKE_INSTALL_PREFIX}"
+                PATH_SUFFIXES build/crypto build lib64 lib
+                )
+        set(JITTER_PC_REQUIRES_PRIVATE "${EXTERNAL_CRYPTO_LIBRARY_NAME}")
+    endif()
+    message(STATUS "Found external crypto library ${LIBCRYPTO_LIBRARY}")
+    target_link_libraries(${PROJECT_NAME} PUBLIC ${LIBCRYPTO_LIBRARY})
+endif()
+
+if(INTERNAL_TIMER AND NOT ${ANDROID})
+    if(NOT CMAKE_SYSTEM_NAME STREQUAL "FreeBSD")
+        target_link_libraries(${PROJECT_NAME} PUBLIC pthread)
+    endif()
+endif()
+
+# testing/validation tools
+add_subdirectory(tests/gcd)
+add_subdirectory(tests/raw-entropy/validation-runtime)
+add_subdirectory(tests/raw-entropy/recording_userspace)
+
+# pkg-config
+configure_package_config_file(
+  ${CMAKE_CURRENT_SOURCE_DIR}/cmake/jitterentropy.pc.in
+  ${CMAKE_CURRENT_BINARY_DIR}/jitterentropy.pc
+  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig
+)
+install(FILES
+  ${CMAKE_CURRENT_BINARY_DIR}/jitterentropy.pc
+  DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig
+)
+
+# cmake
+configure_package_config_file(
+  ${CMAKE_CURRENT_SOURCE_DIR}/cmake/jitterentropyConfig.cmake.in
+  ${CMAKE_CURRENT_BINARY_DIR}/jitterentropyConfig.cmake
+  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake
+)
+write_basic_package_version_file(
+  ${CMAKE_CURRENT_BINARY_DIR}/jitterentropyConfigVersion.cmake
+  VERSION       ${PROJECT_VERSION}
+  COMPATIBILITY SameMajorVersion
+)
+install(FILES
+  ${CMAKE_CURRENT_BINARY_DIR}/jitterentropyConfig.cmake
+  ${CMAKE_CURRENT_BINARY_DIR}/jitterentropyConfigVersion.cmake
+  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake
+)
+
+# man page(s)
+install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/doc/jitterentropy.3
+        DESTINATION ${CMAKE_INSTALL_MANDIR}/man3)
diff --git a/LICENSE b/LICENSE
new file mode 100644
index 00000000000..ba261e9615c
--- /dev/null
+++ b/LICENSE
@@ -0,0 +1,34 @@
+Copyright (C) 2017 - 2026, Stephan Mueller <smueller@chronox.de>
+
+Redistribution and use in source and binary forms, with or without
+modification, are permitted provided that the following conditions
+are met:
+1. Redistributions of source code must retain the above copyright
+   notice, and the entire permission notice in its entirety,
+   including the disclaimer of warranties.
+2. Redistributions in binary form must reproduce the above copyright
+   notice, this list of conditions and the following disclaimer in the
+   documentation and/or other materials provided with the distribution.
+3. The name of the author may not be used to endorse or promote
+   products derived from this software without specific prior
+   written permission.
+
+ALTERNATIVELY, this product may be distributed under the terms of
+the GNU General Public License, in which case the provisions of the GPL2
+are required INSTEAD OF the above restrictions.  (This clause is
+necessary due to a potential bad interaction between the GPL and
+the restrictions contained in a BSD-style copyright.)
+
+THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+DAMAGE.
+
diff --git a/LICENSE.bsd b/LICENSE.bsd
new file mode 100644
index 00000000000..8a704271906
--- /dev/null
+++ b/LICENSE.bsd
@@ -0,0 +1,26 @@
+Redistribution and use in source and binary forms, with or without
+modification, are permitted provided that the following conditions are met:
+
+    1. Redistributions of source code must retain the above copyright
+       notice, this list of conditions and the following disclaimer.
+
+    2. Redistributions in binary form must reproduce the above
+       copyright notice, this list of conditions and the following
+       disclaimer in the documentation and/or other materials provided
+       with the distribution.
+
+    3. The name of the author may not be used to endorse or promote
+       products derived from this software without specific prior
+       written permission.
+
+THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR
+IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
+WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
+DISCLAIMED. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT,
+INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
+(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
+SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
+HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT,
+STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING
+IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
+POSSIBILITY OF SUCH DAMAGE.
diff --git a/LICENSE.gplv2 b/LICENSE.gplv2
new file mode 100644
index 00000000000..3912109b5cd
--- /dev/null
+++ b/LICENSE.gplv2
@@ -0,0 +1,340 @@
+		    GNU GENERAL PUBLIC LICENSE
+		       Version 2, June 1991
+
+ Copyright (C) 1989, 1991 Free Software Foundation, Inc.
+                       51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ Everyone is permitted to copy and distribute verbatim copies
+ of this license document, but changing it is not allowed.
+
+			    Preamble
+
+  The licenses for most software are designed to take away your
+freedom to share and change it.  By contrast, the GNU General Public
+License is intended to guarantee your freedom to share and change free
+software--to make sure the software is free for all its users.  This
+General Public License applies to most of the Free Software
+Foundation's software and to any other program whose authors commit to
+using it.  (Some other Free Software Foundation software is covered by
+the GNU Library General Public License instead.)  You can apply it to
+your programs, too.
+
+  When we speak of free software, we are referring to freedom, not
+price.  Our General Public Licenses are designed to make sure that you
+have the freedom to distribute copies of free software (and charge for
+this service if you wish), that you receive source code or can get it
+if you want it, that you can change the software or use pieces of it
+in new free programs; and that you know you can do these things.
+
+  To protect your rights, we need to make restrictions that forbid
+anyone to deny you these rights or to ask you to surrender the rights.
+These restrictions translate to certain responsibilities for you if you
+distribute copies of the software, or if you modify it.
+
+  For example, if you distribute copies of such a program, whether
+gratis or for a fee, you must give the recipients all the rights that
+you have.  You must make sure that they, too, receive or can get the
+source code.  And you must show them these terms so they know their
+rights.
+
+  We protect your rights with two steps: (1) copyright the software, and
+(2) offer you this license which gives you legal permission to copy,
+distribute and/or modify the software.
+
+  Also, for each author's protection and ours, we want to make certain
+that everyone understands that there is no warranty for this free
+software.  If the software is modified by someone else and passed on, we
+want its recipients to know that what they have is not the original, so
+that any problems introduced by others will not reflect on the original
+authors' reputations.
+
+  Finally, any free program is threatened constantly by software
+patents.  We wish to avoid the danger that redistributors of a free
+program will individually obtain patent licenses, in effect making the
+program proprietary.  To prevent this, we have made it clear that any
+patent must be licensed for everyone's free use or not licensed at all.
+
+  The precise terms and conditions for copying, distribution and
+modification follow.
+
+		    GNU GENERAL PUBLIC LICENSE
+   TERMS AND CONDITIONS FOR COPYING, DISTRIBUTION AND MODIFICATION
+
+  0. This License applies to any program or other work which contains
+a notice placed by the copyright holder saying it may be distributed
+under the terms of this General Public License.  The "Program", below,
+refers to any such program or work, and a "work based on the Program"
+means either the Program or any derivative work under copyright law:
+that is to say, a work containing the Program or a portion of it,
+either verbatim or with modifications and/or translated into another
+language.  (Hereinafter, translation is included without limitation in
+the term "modification".)  Each licensee is addressed as "you".
+
+Activities other than copying, distribution and modification are not
+covered by this License; they are outside its scope.  The act of
+running the Program is not restricted, and the output from the Program
+is covered only if its contents constitute a work based on the
+Program (independent of having been made by running the Program).
+Whether that is true depends on what the Program does.
+
+  1. You may copy and distribute verbatim copies of the Program's
+source code as you receive it, in any medium, provided that you
+conspicuously and appropriately publish on each copy an appropriate
+copyright notice and disclaimer of warranty; keep intact all the
+notices that refer to this License and to the absence of any warranty;
+and give any other recipients of the Program a copy of this License
+along with the Program.
+
+You may charge a fee for the physical act of transferring a copy, and
+you may at your option offer warranty protection in exchange for a fee.
+
+  2. You may modify your copy or copies of the Program or any portion
+of it, thus forming a work based on the Program, and copy and
+distribute such modifications or work under the terms of Section 1
+above, provided that you also meet all of these conditions:
+
+    a) You must cause the modified files to carry prominent notices
+    stating that you changed the files and the date of any change.
+
+    b) You must cause any work that you distribute or publish, that in
+    whole or in part contains or is derived from the Program or any
+    part thereof, to be licensed as a whole at no charge to all third
+    parties under the terms of this License.
+
+    c) If the modified program normally reads commands interactively
+    when run, you must cause it, when started running for such
+    interactive use in the most ordinary way, to print or display an
+    announcement including an appropriate copyright notice and a
+    notice that there is no warranty (or else, saying that you provide
+    a warranty) and that users may redistribute the program under
+    these conditions, and telling the user how to view a copy of this
+    License.  (Exception: if the Program itself is interactive but
+    does not normally print such an announcement, your work based on
+    the Program is not required to print an announcement.)
+
+These requirements apply to the modified work as a whole.  If
+identifiable sections of that work are not derived from the Program,
+and can be reasonably considered independent and separate works in
+themselves, then this License, and its terms, do not apply to those
+sections when you distribute them as separate works.  But when you
+distribute the same sections as part of a whole which is a work based
+on the Program, the distribution of the whole must be on the terms of
+this License, whose permissions for other licensees extend to the
+entire whole, and thus to each and every part regardless of who wrote it.
+
+Thus, it is not the intent of this section to claim rights or contest
+your rights to work written entirely by you; rather, the intent is to
+exercise the right to control the distribution of derivative or
+collective works based on the Program.
+
+In addition, mere aggregation of another work not based on the Program
+with the Program (or with a work based on the Program) on a volume of
+a storage or distribution medium does not bring the other work under
+the scope of this License.
+
+  3. You may copy and distribute the Program (or a work based on it,
+under Section 2) in object code or executable form under the terms of
+Sections 1 and 2 above provided that you also do one of the following:
+
+    a) Accompany it with the complete corresponding machine-readable
+    source code, which must be distributed under the terms of Sections
+    1 and 2 above on a medium customarily used for software interchange; or,
+
+    b) Accompany it with a written offer, valid for at least three
+    years, to give any third party, for a charge no more than your
+    cost of physically performing source distribution, a complete
+    machine-readable copy of the corresponding source code, to be
+    distributed under the terms of Sections 1 and 2 above on a medium
+    customarily used for software interchange; or,
+
+    c) Accompany it with the information you received as to the offer
+    to distribute corresponding source code.  (This alternative is
+    allowed only for noncommercial distribution and only if you
+    received the program in object code or executable form with such
+    an offer, in accord with Subsection b above.)
+
+The source code for a work means the preferred form of the work for
+making modifications to it.  For an executable work, complete source
+code means all the source code for all modules it contains, plus any
+associated interface definition files, plus the scripts used to
+control compilation and installation of the executable.  However, as a
+special exception, the source code distributed need not include
+anything that is normally distributed (in either source or binary
+form) with the major components (compiler, kernel, and so on) of the
+operating system on which the executable runs, unless that component
+itself accompanies the executable.
+
+If distribution of executable or object code is made by offering
+access to copy from a designated place, then offering equivalent
+access to copy the source code from the same place counts as
+distribution of the source code, even though third parties are not
+compelled to copy the source along with the object code.
+
+  4. You may not copy, modify, sublicense, or distribute the Program
+except as expressly provided under this License.  Any attempt
+otherwise to copy, modify, sublicense or distribute the Program is
+void, and will automatically terminate your rights under this License.
+However, parties who have received copies, or rights, from you under
+this License will not have their licenses terminated so long as such
+parties remain in full compliance.
+
+  5. You are not required to accept this License, since you have not
+signed it.  However, nothing else grants you permission to modify or
+distribute the Program or its derivative works.  These actions are
+prohibited by law if you do not accept this License.  Therefore, by
+modifying or distributing the Program (or any work based on the
+Program), you indicate your acceptance of this License to do so, and
+all its terms and conditions for copying, distributing or modifying
+the Program or works based on it.
+
+  6. Each time you redistribute the Program (or any work based on the
+Program), the recipient automatically receives a license from the
+original licensor to copy, distribute or modify the Program subject to
+these terms and conditions.  You may not impose any further
+restrictions on the recipients' exercise of the rights granted herein.
+You are not responsible for enforcing compliance by third parties to
+this License.
+
+  7. If, as a consequence of a court judgment or allegation of patent
+infringement or for any other reason (not limited to patent issues),
+conditions are imposed on you (whether by court order, agreement or
+otherwise) that contradict the conditions of this License, they do not
+excuse you from the conditions of this License.  If you cannot
+distribute so as to satisfy simultaneously your obligations under this
+License and any other pertinent obligations, then as a consequence you
+may not distribute the Program at all.  For example, if a patent
+license would not permit royalty-free redistribution of the Program by
+all those who receive copies directly or indirectly through you, then
+the only way you could satisfy both it and this License would be to
+refrain entirely from distribution of the Program.
+
+If any portion of this section is held invalid or unenforceable under
+any particular circumstance, the balance of the section is intended to
+apply and the section as a whole is intended to apply in other
+circumstances.
+
+It is not the purpose of this section to induce you to infringe any
+patents or other property right claims or to contest validity of any
+such claims; this section has the sole purpose of protecting the
+integrity of the free software distribution system, which is
+implemented by public license practices.  Many people have made
+generous contributions to the wide range of software distributed
+through that system in reliance on consistent application of that
+system; it is up to the author/donor to decide if he or she is willing
+to distribute software through any other system and a licensee cannot
+impose that choice.
+
+This section is intended to make thoroughly clear what is believed to
+be a consequence of the rest of this License.
+
+  8. If the distribution and/or use of the Program is restricted in
+certain countries either by patents or by copyrighted interfaces, the
+original copyright holder who places the Program under this License
+may add an explicit geographical distribution limitation excluding
+those countries, so that distribution is permitted only in or among
+countries not thus excluded.  In such case, this License incorporates
+the limitation as if written in the body of this License.
+
+  9. The Free Software Foundation may publish revised and/or new versions
+of the General Public License from time to time.  Such new versions will
+be similar in spirit to the present version, but may differ in detail to
+address new problems or concerns.
+
+Each version is given a distinguishing version number.  If the Program
+specifies a version number of this License which applies to it and "any
+later version", you have the option of following the terms and conditions
+either of that version or of any later version published by the Free
+Software Foundation.  If the Program does not specify a version number of
+this License, you may choose any version ever published by the Free Software
+Foundation.
+
+  10. If you wish to incorporate parts of the Program into other free
+programs whose distribution conditions are different, write to the author
+to ask for permission.  For software which is copyrighted by the Free
+Software Foundation, write to the Free Software Foundation; we sometimes
+make exceptions for this.  Our decision will be guided by the two goals
+of preserving the free status of all derivatives of our free software and
+of promoting the sharing and reuse of software generally.
+
+			    NO WARRANTY
+
+  11. BECAUSE THE PROGRAM IS LICENSED FREE OF CHARGE, THERE IS NO WARRANTY
+FOR THE PROGRAM, TO THE EXTENT PERMITTED BY APPLICABLE LAW.  EXCEPT WHEN
+OTHERWISE STATED IN WRITING THE COPYRIGHT HOLDERS AND/OR OTHER PARTIES
+PROVIDE THE PROGRAM "AS IS" WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESSED
+OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
+MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE.  THE ENTIRE RISK AS
+TO THE QUALITY AND PERFORMANCE OF THE PROGRAM IS WITH YOU.  SHOULD THE
+PROGRAM PROVE DEFECTIVE, YOU ASSUME THE COST OF ALL NECESSARY SERVICING,
+REPAIR OR CORRECTION.
+
+  12. IN NO EVENT UNLESS REQUIRED BY APPLICABLE LAW OR AGREED TO IN WRITING
+WILL ANY COPYRIGHT HOLDER, OR ANY OTHER PARTY WHO MAY MODIFY AND/OR
+REDISTRIBUTE THE PROGRAM AS PERMITTED ABOVE, BE LIABLE TO YOU FOR DAMAGES,
+INCLUDING ANY GENERAL, SPECIAL, INCIDENTAL OR CONSEQUENTIAL DAMAGES ARISING
+OUT OF THE USE OR INABILITY TO USE THE PROGRAM (INCLUDING BUT NOT LIMITED
+TO LOSS OF DATA OR DATA BEING RENDERED INACCURATE OR LOSSES SUSTAINED BY
+YOU OR THIRD PARTIES OR A FAILURE OF THE PROGRAM TO OPERATE WITH ANY OTHER
+PROGRAMS), EVEN IF SUCH HOLDER OR OTHER PARTY HAS BEEN ADVISED OF THE
+POSSIBILITY OF SUCH DAMAGES.
+
+		     END OF TERMS AND CONDITIONS
+
+	    How to Apply These Terms to Your New Programs
+
+  If you develop a new program, and you want it to be of the greatest
+possible use to the public, the best way to achieve this is to make it
+free software which everyone can redistribute and change under these terms.
+
+  To do so, attach the following notices to the program.  It is safest
+to attach them to the start of each source file to most effectively
+convey the exclusion of warranty; and each file should have at least
+the "copyright" line and a pointer to where the full notice is found.
+
+    <one line to give the program's name and a brief idea of what it does.>
+    Copyright (C) <year>  <name of author>
+
+    This program is free software; you can redistribute it and/or modify
+    it under the terms of the GNU General Public License as published by
+    the Free Software Foundation; either version 2 of the License, or
+    (at your option) any later version.
+
+    This program is distributed in the hope that it will be useful,
+    but WITHOUT ANY WARRANTY; without even the implied warranty of
+    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+    GNU General Public License for more details.
+
+    You should have received a copy of the GNU General Public License
+    along with this program; if not, write to the Free Software
+    Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+
+
+Also add information on how to contact you by electronic and paper mail.
+
+If the program is interactive, make it output a short notice like this
+when it starts in an interactive mode:
+
+    Gnomovision version 69, Copyright (C) year name of author
+    Gnomovision comes with ABSOLUTELY NO WARRANTY; for details type `show w'.
+    This is free software, and you are welcome to redistribute it
+    under certain conditions; type `show c' for details.
+
+The hypothetical commands `show w' and `show c' should show the appropriate
+parts of the General Public License.  Of course, the commands you use may
+be called something other than `show w' and `show c'; they could even be
+mouse-clicks or menu items--whatever suits your program.
+
+You should also get your employer (if you work as a programmer) or your
+school, if any, to sign a "copyright disclaimer" for the program, if
+necessary.  Here is a sample; alter the names:
+
+  Yoyodyne, Inc., hereby disclaims all copyright interest in the program
+  `Gnomovision' (which makes passes at compilers) written by James Hacker.
+
+  <signature of Ty Coon>, 1 April 1989
+  Ty Coon, President of Vice
+
+This General Public License does not permit incorporating your program into
+proprietary programs.  If your program is a subroutine library, you may
+consider it more useful to permit linking proprietary applications with the
+library.  If this is what you want to do, use the GNU Library General
+Public License instead of this License.
diff --git a/Makefile b/Makefile
new file mode 100644
index 00000000000..b594242d2d1
--- /dev/null
+++ b/Makefile
@@ -0,0 +1,113 @@
+# Compile Noise Source as user space application
+
+CC ?= gcc
+#Hardening
+ENABLE_STACK_PROTECTOR ?= 1
+CFLAGS ?= -fwrapv --param ssp-buffer-size=4 -fvisibility=hidden -fPIE -Wcast-align -Wmissing-field-initializers -Wshadow -Wswitch-enum
+CFLAGS +=-Wextra -Wall -pedantic -fPIC -O0 -fwrapv -Wconversion -std=c11
+LDFLAGS +=-Wl,-z,relro,-z,now -lpthread
+
+# Enable internal timer support
+CFLAGS += -DJENT_CONF_ENABLE_INTERNAL_TIMER
+
+GCCVERSIONFORMAT := $(shell echo `$(CC) -dumpversion | tr '.' '\n' | wc -l`)
+ifeq "$(GCCVERSIONFORMAT)" "3"
+  GCC_GTEQ_490 := $(shell expr `$(CC) -dumpversion | sed -e 's/\.\([0-9][0-9]\)/\1/g' -e 's/\.\([0-9]\)/0\1/g' -e 's/^[0-9]\{3,4\}$$/&00/'` \>= 40900)
+else
+  GCC_GTEQ_490 := $(shell expr `$(CC) -dumpfullversion | sed -e 's/\.\([0-9][0-9]\)/\1/g' -e 's/\.\([0-9]\)/0\1/g' -e 's/^[0-9]\{3,4\}$$/&00/'` \>= 40900)
+endif
+
+ifeq "$(ENABLE_STACK_PROTECTOR)" "1"
+  ifeq "$(GCC_GTEQ_490)" "1"
+    CFLAGS += -fstack-protector-strong
+  else
+    CFLAGS += -fstack-protector-all
+  endif
+endif
+
+# Change as necessary
+PREFIX := /usr/local
+# library target directory (either lib or lib64)
+LIBDIR := lib
+
+# include target directory
+INCDIR := include
+SRCDIR := src
+
+INSTALL_STRIP ?= install -s
+
+NAME := jitterentropy
+LIBMAJOR=$(shell cat jitterentropy.h | egrep "define\s+JENT_MAJVERSION" | awk '{print $$3}')
+LIBMINOR=$(shell cat jitterentropy.h | egrep "define\s+JENT_MINVERSION" | awk '{print $$3}')
+LIBPATCH=$(shell cat jitterentropy.h | egrep "define\s+JENT_PATCHLEVEL" | awk '{print $$3}')
+LIBVERSION := $(LIBMAJOR).$(LIBMINOR).$(LIBPATCH)
+
+VPATH := $(SRCDIR)
+C_SRCS := $(notdir $(sort $(wildcard $(SRCDIR)/*.c)))
+C_OBJS := ${C_SRCS:.c=.o}
+OBJS := $(C_OBJS)
+
+analyze_srcs = $(filter %.c, $(sort $(C_SRCS)))
+analyze_plists = $(analyze_srcs:%.c=%.plist)
+
+INCLUDE_DIRS := . $(SRCDIR)
+LIBRARY_DIRS :=
+LIBRARIES := rt
+
+CFLAGS += $(foreach includedir,$(INCLUDE_DIRS),-I$(includedir))
+LDFLAGS += $(foreach librarydir,$(LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS += $(foreach library,$(LIBRARIES),-l$(library))
+
+.PHONY: all scan install clean distclean check $(NAME) $(NAME)-static
+
+all: $(NAME) $(NAME)-static
+
+lib$(NAME).a: $(OBJS)
+	$(AR) rcs lib$(NAME).a $(OBJS)
+
+lib$(NAME).so.$(LIBVERSION): $(OBJS)
+	$(CC) -shared -Wl,-soname,lib$(NAME).so.$(LIBMAJOR) -o lib$(NAME).so.$(LIBVERSION) $(OBJS) $(LDFLAGS)
+
+$(NAME)-static: lib$(NAME).a
+$(NAME): lib$(NAME).so.$(LIBVERSION)
+
+$(analyze_plists): %.plist: %.c
+	@echo "  CCSA  " $@
+	clang --analyze $(CFLAGS) $< -o $@
+
+scan: $(analyze_plists)
+
+cppcheck:
+	cppcheck --force -q --enable=performance --enable=warning --enable=portability $(shell find * -name \*.h -o -name \*.c)
+
+install: install-man install-shared install-includes
+
+install-man:
+	install -d -m 0755 $(DESTDIR)$(PREFIX)/share/man/man3
+	install -m 644 doc/$(NAME).3 $(DESTDIR)$(PREFIX)/share/man/man3/
+	gzip -n -f -9 $(DESTDIR)$(PREFIX)/share/man/man3/$(NAME).3
+
+install-shared:
+	install -d -m 0755 $(DESTDIR)$(PREFIX)/$(LIBDIR)
+	$(INSTALL_STRIP) -m 0755 lib$(NAME).so.$(LIBVERSION) $(DESTDIR)$(PREFIX)/$(LIBDIR)/
+	$(RM) $(DESTDIR)$(PREFIX)/$(LIBDIR)/lib$(NAME).so.$(LIBMAJOR)
+	ln -sf lib$(NAME).so.$(LIBVERSION) $(DESTDIR)$(PREFIX)/$(LIBDIR)/lib$(NAME).so.$(LIBMAJOR)
+	ln -sf lib$(NAME).so.$(LIBMAJOR) $(DESTDIR)$(PREFIX)/$(LIBDIR)/lib$(NAME).so
+
+install-includes:
+	install -d -m 0755 $(DESTDIR)$(PREFIX)/$(INCDIR)
+	install -m 0644 jitterentropy.h $(DESTDIR)$(PREFIX)/$(INCDIR)/
+	install -m 0644 jitterentropy-base-user.h $(DESTDIR)$(PREFIX)/$(INCDIR)/
+
+install-static:
+	install -d -m 0755 $(DESTDIR)$(PREFIX)/$(LIBDIR)
+	install -m 0755 lib$(NAME).a $(DESTDIR)$(PREFIX)/$(LIBDIR)/
+
+clean:
+	@- $(RM) $(NAME)
+	@- $(RM) $(OBJS)
+	@- $(RM) lib$(NAME).so*
+	@- $(RM) lib$(NAME).a
+	@- $(RM) $(analyze_plists)
+
+distclean: clean
diff --git a/README.md b/README.md
new file mode 100644
index 00000000000..83ffa40d0c0
--- /dev/null
+++ b/README.md
@@ -0,0 +1,201 @@
+# Hardware RNG based on CPU timing jitter
+
+The Jitter RNG provides a noise source using the CPU execution timing jitter.
+It does not depend on any system resource other than a high-resolution time
+stamp. It is a small-scale, yet fast entropy source that is viable in almost
+all environments and on a lot of CPU architectures.
+
+The implementation of the Jitter RNG is independent of any operating system.
+As such, it could even run on baremetal without any operating system.
+
+The design of the RNG is given in the documentation found in at
+[http://www.chronox.de/jent](http://www.chronox.de/jent). This documentation also covers the full
+assessment of the SP800-90B compliance as well as all required test code.
+
+## API
+
+The API is documented in the man page jitterentropy.3.
+
+To use the Jitter RNG, the header file jitterentropy.h must be included.
+
+# Build Instructions
+
+To generate the shared library `make` followed by `make install`.
+
+Besides the Makefile based build system, CMake support is also provided.
+This may eases cross compiling or setting the relevant options for BSI's
+functionality class NTG.1, like:
+
+```sh
+mkdir build
+cd build
+cmake -DINTERNAL_TIMER=off -DEXTERNAL_CRYPTO=OPENSSL ..
+make
+```
+CMake may also be used on platforms like Windows or MacOS to ease compilation.
+
+On Linux you may omit the `EXTERNAL_CRYPTO` setting, as the default
+memory handling implementation already implements secure erase and swap
+prevention.
+
+# Operational Considerations
+
+Please keep the following aspects regarding jitterentropy's usage in mind:
+
+* Use no multithreading on a single instace of `struct rand_data`. If multiple
+  threads shall be used, allocate multiple per-thread instances via `jent_entropy_collector_alloc()`.
+* Virtual Machine Monitors/Hypervisor may trap and emulate the platforms native timestamping mechanism,
+  like `rdtsc`, leading to degraded entropy levels. Please check and disable emulation if possible.
+* Activate the health tests (JENT_FORCE_FIPS or JENT_NTG1) if you are operating in a regulated environment
+  and/or have done prior entropy estimation. Failing health tests will block the output of the RNG.
+* Startup tests take a short but noticeable amount of time, you may not create a new jitter RNG instance
+  whenever random bytes are needed.
+* While jitterentropy is a rather fast noise source, don't expect multiple MB/s or GB/s. Use it as seed
+  source for another deterministic RNG if such speeds are needed.
+
+# Android
+
+To compile the code on Android, use the following Makefile:
+
+arch/android/Android.mk	-- NDK make file template that can be used to directly
+			   compile the CPU Jitter RNG code into Android binaries
+
+## Direct CPU instructions
+
+If the function in jent_get_nstime is not available, you can replace the
+jitterentropy-base-user.h with examples from the arch/ directory.
+
+# Testing and Entropy Rate Validation
+
+See `tests/raw-entropy/README.md`.
+
+# Specific Configuration Requirements
+
+In general, no specific configurations are needed to run the Jitter RNG. It is
+intended to deliver sufficient entropy.
+
+However, specific configurations are required if you want to comply with certain
+rules from certain jurisdictions. The following sections outline such
+configuration requirements.
+
+Note, the configurations are given via the `flags` field to be set during
+initialization of the Jitter RNG.
+
+## NIST SP800-90B Compliance
+
+In order for the Jitter RNG to be compliant with the requirements from SP800-90B including the FIPS 140 IG D.K, the following usage constraints must be observed:
+
+### Compilation
+
+No special considerations.
+
+### Initialization
+
+The following flags are to be considered:
+
+- `JENT_NTG1` may be set (i.e. the SP800-90B configuration and the [AIS 20/31 NTG.1 configuration](#ais-2031-ntg1-compliance) can be jointly enabled).
+
+- Either `JENT_FORCE_FIPS` must be set or base OS is in FIPS mode (i.e. the helper function jent_fips_enabled returns true).
+
+- `JENT_FORCE_INTERNAL_TIMER` must not be set.
+
+- All other flags may be set at the caller's discretion.
+
+### Runtime
+
+The Jitter RNG must not be used if the health test returns a permanent error.
+
+### Status
+
+The status returned by the jent_status API must show the following information among others:
+
+- FIPS mode enabled
+
+- Internal timer disabled
+
+- No health test failing
+
+### Testing
+
+The following test evidence must be provided to CMVP for proving the compliance to SP800-90B:
+
+- Apply heuristic analysis mandated by NIST on common behavior - see the
+  [CMUF Entropy Working Group](https://www.cmuf.org/) for the methodology. More
+  information about the working group is given at
+  [NIST](https://csrc.nist.gov/presentations/2023/cmuf-entropy-working-group).
+
+- Obtain CAVP certificate for SHAKE-256 conditioner - use
+  [ACVP-Parser](https://github.com/smuellerDD/acvpparser)
+
+## AIS 20/31 NTG.1 Compliance
+
+In order for the Jitter RNG to be NTG.1 compliant, the following usage constraints must be observed.
+
+### Compilation
+
+No special considerations.
+
+### Initialization
+
+The Jitter RNG must be initialized with the following flag settings:
+
+- `JENT_FORCE_FIPS` may be set (i.e. the NTG.1 configuration and the [SP800-90B configuration](#nist-sp800-90b-compliance) can be jointly enabled).
+
+- `JENT_NTG1` must be set.
+
+- `JENT_FORCE_INTERNAL_TIMER` must not be set.
+
+- `JENT_DISABLE_MEMORY_ACCESS` must not be set.
+
+- All other flags may be set at the caller's discretion.
+
+### Runtime
+
+The Jitter RNG must not be used if the health test returns a permanent error.
+
+### Status
+
+The status returned by the jent_status API must show the following information among others:
+
+- AIS 20/31 NTG.1 mode enabled
+
+- Memory Block Size equal or larger than four times L1 cache
+
+- Internal timer disabled
+
+### Testing
+
+The following test evidence must be provided to the German BSI for proving the compliance to NTG.1:
+
+- Measured entropy rate must show rate 8/OSR or higher (see the file tests/raw-entropy/README.md given in the source code distribution for the test approach as well as the analysis to increase the entropy rate):
+
+	* Hash loop (SP800-90B restart + runtime tests)
+
+	* Memory access loop (SP800-90B restart + runtime tests)
+
+	* Common behavior (SP800-90B restart + runtime tests)
+
+- If the selected OSR after applying the methodology is larger than 20, the Jitter RNG cannot be used on the particular system.
+
+# Version Numbers
+
+The version numbers for this library have the following schema:
+MAJOR.MINOR.PATCHLEVEL
+
+Changes in the major number implies API and ABI incompatible changes, or
+functional changes that require consumer to be updated (as long as this
+number is zero, the API is not considered stable and can change without a
+bump of the major version).
+
+Changes in the minor version are API compatible, but the ABI may change.
+Functional enhancements only are added. Thus, a consumer can be left
+unchanged if enhancements are not considered. The consumer only needs to
+be recompiled.
+
+Patchlevel changes are API / ABI compatible. No functional changes, no
+enhancements are made. This release is a bug fixe release only. The
+consumer can be left unchanged and does not need to be recompiled.
+
+# Author
+
+Stephan Mueller <smueller@chronox.de>
diff --git a/SECURITY.md b/SECURITY.md
new file mode 100644
index 00000000000..b5506eaef7d
--- /dev/null
+++ b/SECURITY.md
@@ -0,0 +1,21 @@
+# Security Issues
+
+The following list tries to enumerate all security issues on a best-effort
+basis.
+
+# Reporting Of Issues
+
+If you detect any new security issues, please file a bug report or send
+a private email to <smueller@chronox.de>.
+
+## 2024-12-30
+
+The API call `jent_read_entropy_safe` contains the logic to transparently handle
+intermittent health test errors by reallocating a new Jitter RNG entropy
+collector handle and increasing the OSR as well as the memory usage. During that
+reallocation, the currently observed APT and RCT counter values are copied info
+the new handle. That copy operation contains an failure for the RCT which
+effectively disabled the RCT for all newly allocated entropy collector
+instances - the other health tests as well as the Jitter RNG itself operates
+still as expected with the newly allocated entropy collector instances. Thanks
+to Joshua Hill for pointing this issue out.
diff --git a/arch/android/Android.mk b/arch/android/Android.mk
new file mode 100644
index 00000000000..0f2f9b83b7e
--- /dev/null
+++ b/arch/android/Android.mk
@@ -0,0 +1,34 @@
+# Copyright (C) 2009 The Android Open Source Project
+#
+# Licensed under the Apache License, Version 2.0 (the "License");
+# you may not use this file except in compliance with the License.
+# You may obtain a copy of the License at
+#
+#      http://www.apache.org/licenses/LICENSE-2.0
+#
+# Unless required by applicable law or agreed to in writing, software
+# distributed under the License is distributed on an "AS IS" BASIS,
+# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
+# See the License for the specific language governing permissions and
+# limitations under the License.
+#
+LOCAL_PATH := $(call my-dir)
+
+include $(CLEAR_VARS)
+
+LOCAL_MODULE    := jitterentropy
+LOCAL_CFLAGS    := -O0 -DCRYPTO_CPU_JITTERENTROPY_STAT
+LOCAL_SRC_FILES := jitterentropy-base.c jitterentropy-stat.c jitterentropy-foldtime.c
+
+# compile into a shared library that can be pulled into an APK
+LOCAL_STATIC_LIBRARIES := android_native_app_glue
+include $(BUILD_SHARED_LIBRARY)
+$(call import-module,android/native_app_glue)
+
+# compilation of a standalone-binary that must be manually moved to
+# Android /data partition for execution.
+#include $(BUILD_EXECUTABLE)
+
+# compilation of the CPU Jitter RNG app
+#LOCAL_SRC_FILES := jitterentropy-base.c jitterentropy-main-user.c
+
diff --git a/arch/android/AndroidManifest.xml b/arch/android/AndroidManifest.xml
new file mode 100644
index 00000000000..53ef7461480
--- /dev/null
+++ b/arch/android/AndroidManifest.xml
@@ -0,0 +1,19 @@
+<?xml version="1.0" encoding="utf-8"?>
+<manifest xmlns:android="http://schemas.android.com/apk/res/android"
+      package="de.chronox.jitterentropy"
+      android:versionCode="1"
+      android:versionName="1.0">
+    <application android:label="jitterentropy" android:hasCode="false">
+        <activity android:name="android.app.NativeActivity"
+                  android:label="jitterentropy"
+                  android:configChanges="orientation|keyboardHidden">
+         <meta-data android:name="android.app.lib_name"
+                    android:value="jitterentropy" />
+            <intent-filter>
+                <action android:name="android.intent.action.MAIN" />
+                <category android:name="android.intent.category.LAUNCHER" />
+            </intent-filter>
+        </activity>
+    </application>
+    <uses-sdk android:minSdkVersion="9" />
+</manifest> 
diff --git a/arch/android/README b/arch/android/README
new file mode 100644
index 00000000000..75c327635cd
--- /dev/null
+++ b/arch/android/README
@@ -0,0 +1,14 @@
+See comments in Android.mk
+
+When compiling an APK, follow roughly these steps
+
+1. create dir <NDK>/jitterentropy
+2. copy AndroidManifest.xml to <NDK>/jitterentropy
+3. copy code and Android.mk to <NDK>/jitterentropy/jni
+4. cd <NDK>/jitterentropy
+5. open eclipse and import project
+6. on console android update project -p . -s
+7. ../ndk-build
+8. in eclipse: open manifest and compile
+
+am start -n de.chronox.jitterentropy/android.app.NativeActivity
diff --git a/arch/jitterentropy-base-power.h b/arch/jitterentropy-base-power.h
new file mode 100644
index 00000000000..c1dff7a3244
--- /dev/null
+++ b/arch/jitterentropy-base-power.h
@@ -0,0 +1,158 @@
+/*
+ * Non-physical true random number generator based on timing jitter.
+ *
+ * Copyright Stephan Mueller <smueller@chronox.de>, 2013 - 2026
+ *
+ * License
+ * =======
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, and the entire permission notice in its entirety,
+ *    including the disclaimer of warranties.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. The name of the author may not be used to endorse or promote
+ *    products derived from this software without specific prior
+ *    written permission.
+ *
+ * ALTERNATIVELY, this product may be distributed under the terms of
+ * the GNU General Public License, in which case the provisions of the GPL are
+ * required INSTEAD OF the above restrictions.  (This clause is
+ * necessary due to a potential bad interaction between the GPL and
+ * the restrictions contained in a BSD-style copyright.)
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef _JITTERENTROPY_BASE_POWER_H
+#define _JITTERENTROPY_BASE_POWER_H
+
+#include <sched.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+/* taken from http://www.ecrypt.eu.org/ebats/cpucycles.html */
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	unsigned long high;
+	unsigned long low;
+	unsigned long newhigh;
+	uint64_t result;
+        __asm__ __volatile__(
+		"Lcpucycles:mftbu %0;mftb %1;mftbu %2;cmpw %0,%2;bne Lcpucycles"
+		: "=r" (high), "=r" (low), "=r" (newhigh)
+		);
+	result = high;
+	result <<= 32;
+	result |= low;
+	*out = result;
+}
+
+static inline void *jent_zalloc(size_t len)
+{
+	void *tmp = NULL;
+	/* we have no secure memory allocation! Hence
+	 * we do not set CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY */
+	tmp = malloc(len);
+	if(NULL != tmp)
+		memset(tmp, 0, len);
+	return tmp;
+}
+
+static inline void jent_memset_secure(void *s, size_t n)
+{
+	memset(s, 0, n);
+	__asm__ __volatile__("" : : "r" (s) : "memory");
+}
+
+static inline void jent_zfree(void *ptr, size_t len)
+{
+	jent_memset_secure(ptr, len);
+	free(ptr);
+}
+
+static inline int jent_fips_enabled(void)
+{
+        return 0;
+}
+
+static inline long jent_ncpu(void)
+{
+	/*
+	 * TODO: return number of available CPUs -
+	 * this code disables timer thread as only one CPU is "detected".
+	 */
+	return 1;
+}
+
+static inline void jent_yield(void)
+{
+	sched_yield();
+}
+
+static inline uint32_t jent_cache_size_roundup(int all_caches)
+{
+#ifdef __linux__
+	long l1 = sysconf(_SC_LEVEL1_DCACHE_SIZE);
+	uint32_t cache_size = 0;
+
+	/* Cache size reported by system */
+	if (l1 > 0)
+		cache_size += (uint32_t)l1;
+
+	if (all_caches) {
+		long l2 = sysconf(_SC_LEVEL2_CACHE_SIZE);
+		long l3 = sysconf(_SC_LEVEL3_CACHE_SIZE);
+
+		if (l2 > 0)
+			cache_size += (uint32_t)l2;
+		if (l3 > 0)
+			cache_size += (uint32_t)l3;
+	}
+
+	/* Force the output_size to be of the form (bounding_power_of_2 - 1). */
+	cache_size |= (cache_size >> 1);
+	cache_size |= (cache_size >> 2);
+	cache_size |= (cache_size >> 4);
+	cache_size |= (cache_size >> 8);
+	cache_size |= (cache_size >> 16);
+
+	if (cache_size == 0)
+		return 0;
+
+	/* Make the output_size the smallest power of 2 strictly greater than cache_size. */
+	cache_size++;
+
+	return cache_size;
+#else
+	(void)all_caches;
+	return 0;
+#endif
+}
+
+/* --- helpers needed in user space -- */
+
+static inline uint64_t rol64(uint64_t x, int n)
+{
+	return ( (x << (n&(64-1))) | (x >> ((64-n)&(64-1))) );
+}
+
+#endif /* _JITTERENTROPY_BASE_POWER_H */
+
diff --git a/arch/jitterentropy-base-s390.h b/arch/jitterentropy-base-s390.h
new file mode 100644
index 00000000000..c7cc25c1908
--- /dev/null
+++ b/arch/jitterentropy-base-s390.h
@@ -0,0 +1,185 @@
+/*
+ * Non-physical true random number generator based on timing jitter.
+ *
+ * Copyright Stephan Mueller <smueller@chronox.de>, 2013 - 2026
+ *
+ * License
+ * =======
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, and the entire permission notice in its entirety,
+ *    including the disclaimer of warranties.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. The name of the author may not be used to endorse or promote
+ *    products derived from this software without specific prior
+ *    written permission.
+ *
+ * ALTERNATIVELY, this product may be distributed under the terms of
+ * the GNU General Public License, in which case the provisions of the GPL are
+ * required INSTEAD OF the above restrictions.  (This clause is
+ * necessary due to a potential bad interaction between the GPL and
+ * the restrictions contained in a BSD-style copyright.)
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef _JITTERENTROPY_BASE_S390_H
+#define _JITTERENTROPY_BASE_S390_H
+
+#include <sched.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	/*
+	 * This is MVS+STCK code! Enable it with -S in the compiler.
+	 *
+	 * uint64_t clk;
+	 * __asm__ volatile("stck %0" : "=m" (clk) : : "cc");
+	 * *out = (uint64_t)(clk);
+	 */
+
+	/*
+	 * This is GCC+STCKE code. STCKE command and data format:
+	 * z/Architecture - Principles of Operation
+	 * http://publibz.boulder.ibm.com/epubs/pdf/dz9zr007.pdf
+	 *
+	 * The current value of bits 0-103 of the TOD clock is stored in bytes
+	 * 1-13 of the sixteen-byte output:
+	 *
+	 * bits 0-7: zeros (reserved for future extention)
+	 * bits 8-111: TOD Clock value
+	 * bits 112-127: Programmable Field
+	 *
+	 * Output bit 59 (TOD-Clock bit 51) effectively increments every
+	 * microsecond. Bits 60 to 111 of STCKE output are fractions of
+	 * a miscrosecond: bit 59 is 1.0us, bit 60 is .5us, bit 61 is .25us,
+	 * bit 62 is .125us, bit 63 is 62.5ns, etc.
+	 *
+	 * Some of these bits can be implemented, some not. 64 bits of
+	 * the TOD clock are implemented usually nowadays, these are
+	 * bits 8-71 of the output.
+	 *
+	 * The stepping value of TOD-clock bit position 63, if implemented,
+	 * is 2^-12 microseconds, or approximately 244 picoseconds. This value
+	 * is called a clock unit.
+	 */
+
+	uint8_t clk[16];
+
+        asm volatile("stcke %0" : "=Q" (clk) : : "cc");
+
+	/* s390x is big-endian, so just perfom a byte-by-byte copy */
+	*out = *(uint64_t *)(clk + 1);
+}
+
+static inline void *jent_zalloc(size_t len)
+{
+	void *tmp = NULL;
+	/* we have no secure memory allocation! Hence
+	 * we do not set CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY */
+	tmp = malloc(len);
+	if(NULL != tmp)
+		memset(tmp, 0, len);
+	return tmp;
+}
+
+static inline void jent_memset_secure(void *s, size_t n)
+{
+	memset(s, 0, n);
+	__asm__ __volatile__("" : : "r" (s) : "memory");
+}
+
+static inline void jent_zfree(void *ptr, size_t len)
+{
+	jent_memset_secure(ptr, len);
+	free(ptr);
+}
+
+static inline int jent_fips_enabled(void)
+{
+        return 0;
+}
+
+static inline long jent_ncpu(void)
+{
+	/*
+	 * TODO: return number of available CPUs -
+	 * this code disables timer thread as only one CPU is "detected".
+	 */
+	return 1;
+}
+
+static inline void jent_yield(void)
+{
+	sched_yield();
+}
+
+static inline uint32_t jent_cache_size_roundup(int all_caches)
+{
+#ifdef __linux__
+	long l1 = sysconf(_SC_LEVEL1_DCACHE_SIZE);
+	uint32_t cache_size = 0;
+
+	/* Cache size reported by system */
+	if (l1 > 0)
+		cache_size += (uint32_t)l1;
+
+	if (all_caches) {
+		long l2 = sysconf(_SC_LEVEL2_CACHE_SIZE);
+		long l3 = sysconf(_SC_LEVEL3_CACHE_SIZE);
+
+		if (l2 > 0)
+			cache_size += (uint32_t)l2;
+		if (l3 > 0)
+			cache_size += (uint32_t)l3;
+	}
+
+	/* Force the output_size to be of the form (bounding_power_of_2 - 1). */
+	cache_size |= (cache_size >> 1);
+	cache_size |= (cache_size >> 2);
+	cache_size |= (cache_size >> 4);
+	cache_size |= (cache_size >> 8);
+	cache_size |= (cache_size >> 16);
+
+	if (cache_size == 0)
+		return 0;
+
+	/* Make the output_size the smallest power of 2 strictly greater than cache_size. */
+	cache_size++;
+
+	return cache_size;
+#else
+	(void)all_caches;
+	return 0;
+#endif
+}
+
+/* --- helpers needed in user space -- */
+
+static inline uint64_t rol64(uint64_t x, int n)
+{
+	return ( (x << (n&(64-1))) | (x >> ((64-n)&(64-1))) );
+}
+
+
+#endif /* _JITTERENTROPY_BASE_S390_H */
+
diff --git a/arch/jitterentropy-base-windows.h b/arch/jitterentropy-base-windows.h
new file mode 100644
index 00000000000..4c468721e80
--- /dev/null
+++ b/arch/jitterentropy-base-windows.h
@@ -0,0 +1,328 @@
+/*
+ * Non-physical true random number generator based on timing jitter.
+ *
+ * Copyright Stephan Mueller <smueller@chronox.de>, 2013 - 2026
+ *
+ * License
+ * =======
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, and the entire permission notice in its entirety,
+ *    including the disclaimer of warranties.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. The name of the author may not be used to endorse or promote
+ *    products derived from this software without specific prior
+ *    written permission.
+ *
+ * ALTERNATIVELY, this product may be distributed under the terms of
+ * the GNU General Public License, in which case the provisions of the GPL are
+ * required INSTEAD OF the above restrictions.  (This clause is
+ * necessary due to a potential bad interaction between the GPL and
+ * the restrictions contained in a BSD-style copyright.)
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ e USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef _JITTERENTROPY_BASE_WINDOWS_H
+#define _JITTERENTROPY_BASE_WINDOWS_H
+
+#include <stdint.h>
+
+#if defined(_MSC_VER) || defined(__MINGW32__)
+typedef int64_t ssize_t;
+#include <windows.h>
+#endif
+
+#include <stdlib.h>
+#include <string.h>
+#include <intrin.h>
+
+#ifdef LIBGCRYPT
+#include <gcrypt.h>
+#endif
+
+#ifdef OPENSSL
+#include <openssl/crypto.h>
+#include <openssl/evp.h>
+#endif
+
+#if defined(AWSLC)
+#include <openssl/crypto.h>
+#endif
+
+#if defined(_M_ARM) || defined(_M_ARM64)
+#include <profileapi.h>
+#include <windows.h>
+#endif
+
+/* Override this, if you want to allocate more than 2 MB of secure memory */
+#ifndef JENT_SECURE_MEMORY_SIZE_MAX
+#define JENT_SECURE_MEMORY_SIZE_MAX 2097152
+#endif
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+#if defined(_M_ARM) || defined(_M_ARM64)
+
+	/* Generic code. */
+	LARGE_INTEGER ticks;
+	QueryPerformanceCounter(&ticks);
+	*out = ticks.QuadPart;
+
+#else
+
+	/* x86, x86_64 intrinsic */
+	*out = __rdtsc();
+
+#endif
+}
+
+static inline size_t jent_round_up_to_pagesize(size_t size) {
+	SYSTEM_INFO si;
+	GetSystemInfo(&si);
+	size_t page_size = si.dwPageSize;
+
+	return (size + page_size - 1) & ~(page_size - 1);
+}
+
+static inline void *jent_zalloc(size_t len)
+{
+#define JENT_BUILD_BUG_ON(condition) ((void)sizeof(char[1 - 2*!!(condition)]))
+	void *tmp = NULL;
+#ifdef LIBGCRYPT
+	/* Set the maximum usable locked memory to 2 MiB at fist call.
+	 *
+	 * You may have to adapt or delete this, if you
+	 * also use libgcrypt at other places in your software!
+	 */
+	if (!gcry_control (GCRYCTL_INITIALIZATION_FINISHED_P)) {
+		gcry_control(GCRYCTL_INIT_SECMEM, JENT_SECURE_MEMORY_SIZE_MAX, 0);
+		gcry_control(GCRYCTL_INITIALIZATION_FINISHED, 0);
+	}
+	/* When using the libgcrypt secure memory mechanism, all precautions
+	 * are taken to protect our state. If the user disables secmem during
+	 * runtime, it is his decision and we thus try not to overrule his
+	 * decision for less memory protection. */
+#define CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+	tmp = gcry_xmalloc_secure(len);
+#elif defined(AWSLC)
+	tmp = OPENSSL_malloc(len);
+#elif defined(OPENSSL)
+	/* We only call secure malloc initialization here,
+	 * if not already done. The 2 MiB max. reserved here
+	 * are sufficient for jitterentropy but probably
+	 * too small for a whole application doing crypto
+	 * operations with OpenSSL.
+	 *
+	 * Both min and max value must be power of 2.
+	 * min must be smaller than max.
+	 *
+	 * May preallocate more before making the first
+	 * call into jitterentropy!*/
+	if (CRYPTO_secure_malloc_initialized() ||
+	    CRYPTO_secure_malloc_init(JENT_SECURE_MEMORY_SIZE_MAX, 32)) {
+		tmp = OPENSSL_secure_malloc(len);
+	}
+#define CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+	/* If secure memory was not available, OpenSSL
+	 * falls back to "normal" memory. So double check. */
+	if (tmp && !CRYPTO_secure_allocated(tmp)) {
+		OPENSSL_secure_free(tmp);
+		tmp = NULL;
+	}
+#else
+#ifndef JENT_CONF_RELAX_MLOCK
+#define CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+	size_t minWS, maxWS;
+	JENT_BUILD_BUG_ON(JENT_SECURE_MEMORY_SIZE_MAX / 2 == 0);
+	GetProcessWorkingSetSize(GetCurrentProcess(), &minWS, &maxWS);
+	if (maxWS < JENT_SECURE_MEMORY_SIZE_MAX && !SetProcessWorkingSetSizeEx(
+		GetCurrentProcess(),
+		JENT_SECURE_MEMORY_SIZE_MAX / 2, JENT_SECURE_MEMORY_SIZE_MAX,
+		QUOTA_LIMITS_HARDWS_MIN_ENABLE
+	)) {
+		goto out;
+	}
+	len = jent_round_up_to_pagesize(len);
+	tmp = VirtualAlloc(NULL, len, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE);
+	if (!tmp) {
+		goto out;
+	}
+	if (!VirtualLock(tmp, len)) {
+		free(tmp);
+		tmp = NULL;
+		goto out;
+	}
+#else
+	tmp = malloc(len);
+#endif
+#endif /* LIBGCRYPT */
+	if(NULL != tmp)
+		SecureZeroMemory(tmp, len);
+out:
+	return tmp;
+
+#undef JENT_BUILD_BUG_ON
+}
+
+static inline void jent_memset_secure(void *s, size_t n)
+{
+#if defined(AWSLC) || defined(OPENSSL)
+	OPENSSL_cleanse(s, n);
+#else
+	SecureZeroMemory(s, n);
+#endif
+}
+
+static inline void jent_zfree(void *ptr, size_t len)
+{
+#ifdef LIBGCRYPT
+	/* gcry_free automatically wipes memory allocated with
+	 * gcry_(x)malloc_secure */
+	(void) len;
+	gcry_free(ptr);
+#elif defined(AWSLC)
+	/* AWS-LC stores the length of allocated memory internally and automatically wipes it in OPENSSL_free */
+	(void) len;
+	OPENSSL_free(ptr);
+#elif defined(OPENSSL)
+	OPENSSL_cleanse(ptr, len);
+	OPENSSL_secure_free(ptr);
+#else
+	SecureZeroMemory(ptr, len);
+#ifndef JENT_CONF_RELAX_MLOCK
+	len = jent_round_up_to_pagesize(len);
+	VirtualUnlock(ptr, len);
+	VirtualFree(ptr, 0, MEM_RELEASE);
+#else
+	free(ptr);
+#endif
+#endif /* LIBGCRYPT */
+}
+
+static inline int jent_fips_enabled(void)
+{
+#ifdef LIBGCRYPT
+	return gcry_fips_mode_active();
+#elif defined(AWSLC)
+	return FIPS_mode();
+#elif defined(OPENSSL)
+	return EVP_default_properties_is_fips_enabled(NULL);
+#else
+	return 0;
+#endif /* LIBGCRYPT */
+}
+
+static inline long jent_ncpu(void)
+{
+	return (long)GetActiveProcessorCount(ALL_PROCESSOR_GROUPS);
+}
+
+static inline void jent_yield(void)
+{
+	YieldProcessor();
+	SwitchToThread();
+}
+
+static inline uint32_t jent_cache_size_roundup(int all_caches)
+{
+	uint32_t cache_size = 0;
+	DWORD l1 = 0, l2 = 0, l3 = 0;
+	DWORD len = 0;
+	PSYSTEM_LOGICAL_PROCESSOR_INFORMATION buffer = NULL;
+
+	/* First call to get buffer size */
+	if (!GetLogicalProcessorInformation(NULL, &len) &&
+		GetLastError() != ERROR_INSUFFICIENT_BUFFER) {
+		return 0;
+	}
+
+	buffer = (PSYSTEM_LOGICAL_PROCESSOR_INFORMATION)malloc(len);
+	if (!buffer)
+		return 0;
+
+	/* Second call to retrieve data */
+	if (!GetLogicalProcessorInformation(buffer, &len)) {
+		free(buffer);
+		return 0;
+	}
+
+	DWORD count = len / sizeof(SYSTEM_LOGICAL_PROCESSOR_INFORMATION);
+
+	for (DWORD i = 0; i < count; i++) {
+		if (buffer[i].Relationship == RelationCache) {
+			CACHE_DESCRIPTOR* cache = &buffer[i].Cache;
+
+			if (cache->Level == 1 && cache->Type == CacheData) {
+				l1 = cache->Size;
+			}
+			else if (cache->Level == 2 && (cache->Type == CacheUnified || cache->Type == CacheData)) {
+				l2 = cache->Size;
+			}
+			else if (cache->Level == 3 && (cache->Type == CacheUnified || cache->Type == CacheData)) {
+				l3 = cache->Size;
+			}
+		}
+	}
+
+	free(buffer);
+
+	/* Cache size reported by system */
+	if (l1 > 0)
+		cache_size += (uint32_t)l1;
+	if (all_caches) {
+		if (l2 > 0)
+			cache_size += (uint32_t)l2;
+		if (l3 > 0)
+			cache_size += (uint32_t)l3;
+	}
+
+	/*
+	 * Force the output_size to be of the form
+	 * (bounding_power_of_2 - 1).
+	 */
+	cache_size |= (cache_size >> 1);
+	cache_size |= (cache_size >> 2);
+	cache_size |= (cache_size >> 4);
+	cache_size |= (cache_size >> 8);
+	cache_size |= (cache_size >> 16);
+
+	if (cache_size == 0)
+		return 0;
+
+	/*
+	 * Make the output_size the smallest power of 2 strictly
+	 * greater than cache_size.
+	 */
+	cache_size++;
+
+	return cache_size;
+}
+
+/* --- helpers needed in user space -- */
+
+/* note: these helper functions are shamelessly stolen from the kernel :-) */
+
+static inline uint64_t rol64(uint64_t word, unsigned int shift)
+{
+	return (word << shift) | (word >> (64 - shift));
+}
+
+#endif /* _JITTERENTROPY_BASE_WINDOWS_H */
+
diff --git a/arch/jitterentropy-base-x86.h b/arch/jitterentropy-base-x86.h
new file mode 100644
index 00000000000..77f97a99c7f
--- /dev/null
+++ b/arch/jitterentropy-base-x86.h
@@ -0,0 +1,161 @@
+/*
+ * Non-physical true random number generator based on timing jitter.
+ *
+ * Copyright Stephan Mueller <smueller@chronox.de>, 2013 - 2026
+ *
+ * License
+ * =======
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, and the entire permission notice in its entirety,
+ *    including the disclaimer of warranties.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. The name of the author may not be used to endorse or promote
+ *    products derived from this software without specific prior
+ *    written permission.
+ *
+ * ALTERNATIVELY, this product may be distributed under the terms of
+ * the GNU General Public License, in which case the provisions of the GPL are
+ * required INSTEAD OF the above restrictions.  (This clause is
+ * necessary due to a potential bad interaction between the GPL and
+ * the restrictions contained in a BSD-style copyright.)
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef _JITTERENTROPY_BASE_X86_H
+#define _JITTERENTROPY_BASE_X86_H
+
+#include <sched.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+typedef uint64_t __u64;
+
+/* taken from Linux kernel */
+#ifdef __x86_64__
+#define DECLARE_ARGS(val, low, high)    unsigned long low, high
+#define EAX_EDX_VAL(val, low, high)     ((low) | (high) << 32)
+#define EAX_EDX_RET(val, low, high)     "=a" (low), "=d" (high)
+#else
+#define DECLARE_ARGS(val, low, high)    unsigned long long val
+#define EAX_EDX_VAL(val, low, high)     (val)
+#define EAX_EDX_RET(val, low, high)     "=A" (val)
+#endif
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	DECLARE_ARGS(val, low, high);
+	__asm__ __volatile__("rdtsc" : EAX_EDX_RET(val, low, high));
+	*out = EAX_EDX_VAL(val, low, high);
+}
+
+static inline void *jent_zalloc(size_t len)
+{
+	void *tmp = NULL;
+	/* we have no secure memory allocation! Hence
+	 * we do not set CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY */
+	tmp = malloc(len);
+	if(NULL != tmp)
+		memset(tmp, 0, len);
+	return tmp;
+}
+
+static inline void jent_memset_secure(void *s, size_t n)
+{
+	memset(s, 0, n);
+	__asm__ __volatile__("" : : "r" (s) : "memory");
+}
+
+static inline void jent_zfree(void *ptr, size_t len)
+{
+	jent_memset_secure(ptr, len);
+	free(ptr);
+}
+
+static inline int jent_fips_enabled(void)
+{
+        return 0;
+}
+
+static inline long jent_ncpu(void)
+{
+	/*
+	 * TODO: return number of available CPUs -
+	 * this code disables timer thread as only one CPU is "detected".
+	 */
+	return 1;
+}
+
+static inline void jent_yield(void)
+{
+	sched_yield();
+}
+
+static inline uint32_t jent_cache_size_roundup(int all_caches)
+{
+#ifdef __linux__
+	long l1 = sysconf(_SC_LEVEL1_DCACHE_SIZE);
+	uint32_t cache_size = 0;
+
+	/* Cache size reported by system */
+	if (l1 > 0)
+		cache_size += (uint32_t)l1;
+
+	if (all_caches) {
+		long l2 = sysconf(_SC_LEVEL2_CACHE_SIZE);
+		long l3 = sysconf(_SC_LEVEL3_CACHE_SIZE);
+
+		if (l2 > 0)
+			cache_size += (uint32_t)l2;
+		if (l3 > 0)
+			cache_size += (uint32_t)l3;
+	}
+
+	/* Force the output_size to be of the form (bounding_power_of_2 - 1). */
+	cache_size |= (cache_size >> 1);
+	cache_size |= (cache_size >> 2);
+	cache_size |= (cache_size >> 4);
+	cache_size |= (cache_size >> 8);
+	cache_size |= (cache_size >> 16);
+
+	if (cache_size == 0)
+		return 0;
+
+	/* Make the output_size the smallest power of 2 strictly greater than cache_size. */
+	cache_size++;
+
+	return cache_size;
+#else
+	(void)all_caches;
+	return 0;
+#endif
+}
+
+/* --- helpers needed in user space -- */
+
+static inline uint64_t rol64(uint64_t x, int n)
+{
+	return ( (x << (n&(64-1))) | (x >> ((64-n)&(64-1))) );
+}
+
+
+#endif /* _JITTERENTROPY_BASE_X86_H */
+
diff --git a/cmake/jitterentropy.pc.in b/cmake/jitterentropy.pc.in
new file mode 100644
index 00000000000..f86f888bf62
--- /dev/null
+++ b/cmake/jitterentropy.pc.in
@@ -0,0 +1,14 @@
+prefix=@CMAKE_INSTALL_PREFIX@
+exec_prefix=${prefix}
+libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+
+Name: @PROJECT_NAME@
+Description: Hardware RNG based on CPU timing jitter
+Version: @PROJECT_VERSION@
+URL: https://www.chronox.de/jent/
+Libs: -L${libdir} @JITTER_PC_LIBS@
+Libs.private: @JITTER_PC_LIBS_PRIVATE@
+Requires: @JITTER_PC_REQUIRES@
+Requires.private: @JITTER_PC_REQUIRES_PRIVATE@
+Cflags: -I${includedir}
\ No newline at end of file
diff --git a/cmake/jitterentropyConfig.cmake.in b/cmake/jitterentropyConfig.cmake.in
new file mode 100644
index 00000000000..5d9f70f0604
--- /dev/null
+++ b/cmake/jitterentropyConfig.cmake.in
@@ -0,0 +1,5 @@
+@PACKAGE_INIT@
+
+include(${CMAKE_CURRENT_LIST_DIR}/jitterentropyTargets.cmake)
+
+check_required_components(jitterentropy)
\ No newline at end of file
diff --git a/doc/README b/doc/README
new file mode 100644
index 00000000000..0fbcf69ce39
--- /dev/null
+++ b/doc/README
@@ -0,0 +1 @@
+For design documentation, see http://www.chronox.de
diff --git a/doc/jitterentropy.3 b/doc/jitterentropy.3
new file mode 100644
index 00000000000..7d3c7b3f4ed
--- /dev/null
+++ b/doc/jitterentropy.3
@@ -0,0 +1,350 @@
+.\" Copyright (c) 2013 - 2026 by Stephan Mueller (smueller@chronox.de)
+.\"
+.\" Permission is granted to make and distribute verbatim copies of this
+.\" manual provided the copyright notice and this permission notice are
+.\" preserved on all copies.
+.\"
+.\" Permission is granted to copy and distribute modified versions of this
+.\" manual under the conditions for verbatim copying, provided that the
+.\" entire resulting derived work is distributed under the terms of a
+.\" permission notice identical to this one.
+.\"
+.\" Formatted or processed versions of this manual, if unaccompanied by
+.\" the source, must acknowledge the copyright and authors of this work.
+.\" License.
+.TH JITTERENTROPY 3  2021-03-08
+.SH NAME
+jitterentropy \- CPU Jitter Random Number Generator
+.SH SYNOPSIS
+.nf
+.B #include <jitterentropy.h>
+.sp
+.BI "int jent_entropy_switch_notime_impl(struct jent_notime_thread *" new_thread );
+.sp
+.BI "int jent_set_fips_failure_callback(jent_fips_failure_cb " cb ");
+.sp
+.BI "int jent_entropy_init(" void ");
+.sp
+.BI "int jent_entropy_init_ex(unsigned int " osr ", unsigned int " flags );
+.sp
+.BI "struct rand_data *jent_entropy_collector_alloc(unsigned int " osr ",
+.BI "                                               unsigned int " flags );
+.sp
+.BI "void jent_entropy_collector_free(struct rand_data *" entropy_collector );
+.sp
+.BI "ssize_t jent_read_entropy(struct rand_data *" entropy_collector ",
+.BI "                          char *" data ", size_t " len );
+.sp
+.BI "ssize_t jent_read_entropy_safe(struct rand_data **" entropy_collector ",
+.BI "                               char *" data ", size_t " len );
+.sp
+.BI "#define JENT_MAJVERSION x"
+.sp
+.BI "#define JENT_MINVERSION y"
+.sp
+.BI "#define JENT_PATCHLEVEL z"
+.sp
+.BI "#define JENT_VERSION (...)"
+.sp
+.BI "unsigned int jent_version(" void ");
+.fi
+.SH DESCRIPTION
+The
+.I jitterentropy
+library provides a source of good entropy by collecting CPU
+executing time jitter. The entropy in the CPU execution time
+jitter is magnified by the CPU Jitter Random Number Generator.
+The CPU Jitter Random Number Generator uses the CPU execution
+timing jitter to generate a bit stream which complies with
+different statistical measurements that determine the bit
+stream is random.
+.LP
+The CPU Jitter Random Number Generator delivers entropy which
+follows information theoretical requirements. Based on these
+studies and the implementation, the caller can assume that
+one bit of data extracted from the CPU Jitter Random Number
+Generator holds one bit of entropy.
+.LP
+The CPU Jitter Random Number Generator provides a decentralized
+source of entropy where the caller does not need to rely
+on a centrally maintained source of entropy like
+.IR /dev/random
+or
+.IR /dev/urandom .
+.LP
+.BR jent_entropy_switch_notime_impl ()
+allows the caller to set a thread handler that is used by the
+Jitter RNG if it operates in the timer-less mode. See
+.IR jitterentropy.h
+for a documentation of
+.IR new_thread .
+This function must be called before
+.BR jent_entropy_init ()
+as after this call, the change of the thread handler is denied.
+.LP
+.BR jent_set_fips_failure_callback ()
+allows the caller to set a callback that is invoked by the
+Jitter RNG when a health test failure is detected. The callback
+specified with the parameter
+.BR cb
+to the API function receives the Jitter RNG state with the parameter
+.BR ec
+and the FIPS health test failure with the parameter
+.BR health_failure .
+his function must be called before
+.BR jent_entropy_init ()
+as after this call, the change of the callback is denied.
+.LP
+.BR jent_entropy_init ()
+initializes the CPU Jitter Random Number Generator. The function
+performs statistical tests to verify that the underlying system
+offers the properties needed for measuring and collecting entropy.
+If the initialization is successful, which implies that the
+statistical tests indicate the underlying system is appropriate,
+the call returns with
+.IR 0 .
+A return code other than
+.IR 0
+indicates a failure where the calling application
+.B MUST NOT
+use the CPU Jitter Random Number Generator. Also note that,
+specifically error codes
+.IR ERCT
+and
+.IR EHEALTH
+indicate health test failure.
+.LP
+.BR jent_entropy_init_ex ()
+behaves identically to
+.BR jent_entropy_init ()
+except that it allows the caller to provide the
+.IR osr
+and
+.IR flags
+parameters which should be identical to the subsequent invocation of
+.BR jent_entropy_collector_alloc ().
+When specifying an oversampling rate
+.IR osr
+different than the default, the startup test honor this value and adjust
+the self-test cut-off thresholds to the same values as used at runtime.
+.LP
+.BR jent_entropy_collector_alloc ()
+allocates a CPU Jitter entropy collector instance and returns the handle
+to the caller. If the allocation fails, including memory
+constraints, the call returns
+.IR NULL .
+The function requires two arguments, the oversampling rate
+.IR osr
+and a set of flags with
+.IR flags .
+The
+.IR osr
+value defines the amount of oversampling performed by the entropy
+collector. Usually, a caller wants to provide the value 0 here to
+apply the default oversampling. The call ensures that any value
+lower than
+.B JENT_MIN_OSR
+is converted to
+.B JENT_MIN_OSR
+automatically.
+.LP
+The
+.IR flags
+value is either zero or one or more of the following flags.
+.TP
+.B JENT_DISABLE_MEMORY_ACCESS
+If the system is constrained with memory, this flag
+disables the allocation of that memory and therefore memory accesses. But
+that also implies that the entropy collection process only relies on the
+complexity of the CPU. Note, if somebody knows all details of that CPU
+complexity, that person may potentially reduce the entropy delivered by the CPU
+complexity. If that person can push the generated entropy below a threshold,
+the CPU Jitter random number generator starts overestimating entropy from the
+noise source. Thus, disabling memory accesses and relying only on the CPU
+complexity should only be done if you really know what you are doing.
+.TP
+.B JENT_FORCE_INTERNAL_TIMER
+This flag can be used to force the Jitter RNG to use the internal
+high-resolution timer instead of using the hardware time stamp. Commonly,
+the startup self test performed with
+.BR jent_entropy_init ()
+uses the hardware timer with precedence if it is identified to be appropriate
+for entropy collection. If the internal timer is not compiled, requesting
+this flag returns an error. Even though a separate thread is spawned
+to provide a high-resolution time stamp, this entire operation is completely
+thread-safe as all relevant data is maintained as part of the
+.IR entropy_collector
+data structure.
+.TP
+.B JENT_DISABLE_INTERNAL_TIMER
+This flag can be used to ensure that the internal timer is not used.
+If this flag is used together with
+.B JENT_FORCE_INTERNAL_TIMER
+this is treated as an error and the allocation returns NULL. Also,
+in case
+.BR jent_entropy_init ()
+detects that the internal timer shall be used but the disable flag
+is set, the allocation returns NULL.
+.TP
+.B JENT_FORCE_FIPS
+Force full FIPS 140 and SP800-90B compliance irrespective of the
+FIPS setting of the underlying operating system.
+.TP
+.B JENT_NTG1
+Enable the BSI AIS 20/31 v3.0 NTG.1 compliant behavior.
+.TP
+.B JENT_MAX_MEMSIZE_*
+Define the maximum amount of memory that the Jitter RNG will use
+for its operation supporting the collection of raw noise. Without
+using one of these flags, the Jitter RNG uses a built-in limit.
+The larger the amount of memory is the more entropy is collected.
+Yet, the default value is safe on most CPUs. If you have memory
+pressure but the entropy rate of your CPU is sufficient a lower
+memory size may be used. Contrary when having sufficient memory
+but insufficient entropy, larger memory sizes may be specified.
+In any case, the Jitter RNG uses at most as much memory as the
+sum of the CPU's data caches.
+.LP
+.BR jent_entropy_collector_free()
+zeroizes and frees the given CPU Jitter entropy collector instance.
+.LP
+.BR jent_read_entropy ()
+generates a random bit stream and returns it to the caller.
+.IR entropy_collector
+is the CPU Jitter entropy collector instance which shall be used
+to obtain random numbers.
+.IR data
+is the destination memory location where the random bit stream
+is written to. The memory must have already been allocated by the
+caller.
+.IR len
+is a length value provided by the caller indicating the number
+of bytes the CPU Jitter Random Number Generator shall generate.
+The caller can provide any value greater than 0. The caller
+must ensure that
+.IR data
+is at least als big as
+.IR len
+indicates. The function returns the number of bytes generated
+when the request is successfully completed. If the function returns
+the error code
+.IR -1
+then the caller handed in a non-initialized (i.e. NULL value)
+for the entropy collector. The return code of
+.IR -2
+indicates the SP800-90B repetition count online health test failed.
+The error code of
+.IR -3
+specifies that the SP800-90B adaptive proportion online health test
+failed.
+.IR -4
+marks that the internal timer generator cannot be initialized.
+.IR -5
+specifies that the LAG predictor health test failed.
+.IR -6
+indicates that the Repetitive Count Test (RCT) failed permanently.
+.IR -7
+indicates that the Adaptive Proportion Test (APT) failed permanently.
+.IR -8
+indicates that the LAG prediction test failed permanently.
+.LP
+When either online health test fails the Jitter RNG will not
+have any data provided in
+.IR data .
+The entropy collector instance will remain in error state. To recover,
+the entropy collector instance
+.B MUST
+be deallocated and a fresh instance must be allocated. It is
+recommended that you increase the
+.IR osr
+value at least by one when newly allocating the Jitter RNG with
+.BR jent_entropy_collector_alloc ()
+which implies that the health tests are less sensitive due to the
+fact that the assumed entropy rate of the noise source is lower.
+.LP
+.BR jent_read_entropy_safe ()
+is a service function to and therefore operates identically to
+.BR jent_read_entropy ()
+with the exception that it automatically re-allocates the entropy collector
+if a health test failure is observed. Before reallocation, a
+new power-on health test is performed. The allocation of the new entropy
+collector automatically increases the OSR by one. This is done based
+on the idea that a health test failure indicates that the assumed
+entropy rate is too high.
+.LP
+Note the function returns with an health test error if the OSR is
+getting too large. If an error is returned by this function, the Jitter
+RNG is not safe to be used on the current system.
+.LP
+The function
+.BR jent_read_entropy_safe ()
+has the same error codes as
+.BR jent_read_entropy ().
+.LP
+.BR JENT_MAJVERSION
+indicates API / ABI incompatible changes, functional changes that require
+consumer to be updated.
+.LP
+.BR JENT_MINVERSION
+indicates API compatible, ABI may change, functional enhancements only,
+consumer can be left unchanged if enhancements are not considered.
+.LP
+.BR JENT_PATCHLEVEL
+indicates API / ABI compatible, no functional changes, no enhancements, bug
+fixes only. Also, the entropy collection is not changed in any way that
+would necessitate a re-assessment.
+.LP
+.BR JENT_VERSION
+the version number of the library as an integer value that is monotonically
+increasing. The version numbers are multiples of 100. For example, version
+1.2.3 is converted to 1020300 -- the last two digits are reserved for
+future use.
+.LP
+.BR jent_version ()
+returns
+.BR JENT_VERSION.
+.PP
+.SH FIPS 140-3 Considerations
+In order for the Jitter RNG to execute compliant to FIPS 140-3 and by
+extension also SP800-90B and SP800-90C compliant, the following
+considerations must be applied:
+.TP
+.B Enable FIPS mode
+The FIPS mode is enabled by using the
+.IR JENT_FORCE_FIPS
+flag during initialization of the Jitter RNG library. On Linux, the
+the FIPS mode is transparently enabled if the entire operating system
+was booted in FIPS mode, usually by using the "fips=1" Linux kernel
+command line parameter.
+.TP
+.B Perform heursitic entropy analysis
+The test tool set provided as part of the Jitter RNG library source
+distribution contains the helper to obtain raw noise data at runtime
+as well as at initialization time to calculate the SP800-90B entropy rate.
+This rate must be above 0.333, the implied heuristic minimum by the Jitter
+RNG library.
+.TP
+.B Resolve insufficient entropy
+If insufficient entropy is found during the aforementioned SP800-90B
+analysis, the test tool set provides a helper to analyze optimal
+settings - see the test tool set for raw entropy for details. The resulting
+configuration values are expected to be used with the
+.IR flags
+parameter of the calls
+.BR jent_entropy_collector_alloc ()
+and
+.BR jent_entropy_init_ex () .
+It is recommended that the function
+.BR jent_read_entropy_safe ()
+API call is used for generating random numbers.
+.PP
+.SH NOTES
+In addition to use the generated random bit stream directly
+for cryptographic operations, the output of
+.BR jent_read_entropy ()
+can be used for seeding a deterministic random number generator.
+.PP
+.SH SEE ALSO
+http://www.chronox.de provides the design description,
+the entropy and statistical analyses as well as a number of
+test cases.
diff --git a/jitterentropy-base-user.h b/jitterentropy-base-user.h
new file mode 100644
index 00000000000..ad160dfcf13
--- /dev/null
+++ b/jitterentropy-base-user.h
@@ -0,0 +1,658 @@
+/*
+ * Non-physical true random number generator based on timing jitter.
+ *
+ * Copyright Stephan Mueller <smueller@chronox.de>, 2013 - 2026
+ *
+ * License
+ * =======
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, and the entire permission notice in its entirety,
+ *    including the disclaimer of warranties.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. The name of the author may not be used to endorse or promote
+ *    products derived from this software without specific prior
+ *    written permission.
+ *
+ * ALTERNATIVELY, this product may be distributed under the terms of
+ * the GNU General Public License, in which case the provisions of the GPL are
+ * required INSTEAD OF the above restrictions.  (This clause is
+ * necessary due to a potential bad interaction between the GPL and
+ * the restrictions contained in a BSD-style copyright.)
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef _JITTERENTROPY_BASE_USER_H
+#define _JITTERENTROPY_BASE_USER_H
+
+/*
+ * Set the following defines as needed for your environment
+ * Compilation for AWS-LC     #define AWSLC
+ * Compilation for libgcrypt  #define LIBGCRYPT
+ * Compilation for OpenSSL    #define OPENSSL
+ */
+
+#include <sys/types.h>
+#include <sys/stat.h>
+
+#include <limits.h>
+#include <time.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <fcntl.h>
+#include <unistd.h>
+#include <errno.h>
+#include <sched.h>
+
+#ifdef LIBGCRYPT
+#include <gcrypt.h>
+#endif
+
+#ifdef OPENSSL
+#include <openssl/crypto.h>
+#include <openssl/evp.h>
+#endif
+
+#if defined(AWSLC)
+#include <openssl/crypto.h>
+#endif
+
+#if defined(__linux__) || defined(__FreeBSD__) || defined(__OpenBSD__) || defined(__NetBSD__) || defined(__APPLE__)
+#include <sys/mman.h>
+#endif
+
+#ifdef __MACH__
+#include <assert.h>
+#include <CoreServices/CoreServices.h>
+#include <mach/mach.h>
+#include <mach/mach_time.h>
+#include <unistd.h>
+#endif
+
+#ifdef __APPLE__
+#include <sys/sysctl.h>
+#endif
+
+/* Override this, if you want to allocate more than 2 MB of secure memory */
+#ifndef JENT_SECURE_MEMORY_SIZE_MAX
+#define JENT_SECURE_MEMORY_SIZE_MAX 2097152
+#endif
+
+#if (__x86_64__) || (__i386__)
+/* Support rdtsc read on 64-bit and 32-bit x86 architectures */
+
+#ifdef __x86_64__
+/* specify 64 bit type since long is 32 bits in LLP64 x86_64 systems */
+# define DECLARE_ARGS(val, low, high)    uint64_t low, high
+# define EAX_EDX_VAL(val, low, high)     ((low) | (high) << 32)
+# define EAX_EDX_RET(val, low, high)     "=a" (low), "=d" (high)
+#elif __i386__
+# define DECLARE_ARGS(val, low, high)    unsigned long long val
+# define EAX_EDX_VAL(val, low, high)     val
+# define EAX_EDX_RET(val, low, high)     "=A" (val)
+#endif
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	DECLARE_ARGS(val, low, high);
+#ifdef __sun__
+	__asm("rdtsc" : EAX_EDX_RET(val, low, high));
+#else
+	__asm__ __volatile__("rdtsc" : EAX_EDX_RET(val, low, high));
+#endif
+	*out = EAX_EDX_VAL(val, low, high);
+}
+
+#elif defined(__aarch64__)
+
+#ifndef AARCH64_NSTIME_REGISTER
+#define AARCH64_NSTIME_REGISTER "cntvct_el0"
+#endif
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	uint64_t ctr_val;
+#if !defined(__MACH__)
+	/*
+	 * Use the system counter for aarch64 (64 bit ARM)...
+	 */
+	__asm__ __volatile__("mrs %0, " AARCH64_NSTIME_REGISTER : "=r" (ctr_val));
+#else
+	/*
+	 * Except on modern Apple platforms. Especially on M1 generation Arm64
+	 * CPUs, the system counter is too coarse. Instead, use
+	 * clock_gettime_nsec_np(CLOCK_UPTIME_RAW), that is equivalent to
+	 * march_absolute_time(), but scaled to nanoseconds. See e.g.
+	 * https://www.manpagez.com/man/3/clock_gettime_nsec_np/.
+	 */
+	ctr_val = clock_gettime_nsec_np(CLOCK_UPTIME_RAW);
+#endif
+	*out = ctr_val;
+}
+
+#elif defined(__s390x__)
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	/*
+	 * This is MVS+STCK code! Enable it with -S in the compiler.
+	 *
+	 * uint64_t clk;
+	 * __asm__ __volatile__("stck %0" : "=m" (clk) : : "cc");
+	 * *out = (uint64_t)(clk);
+	 */
+
+	/*
+	 * This is GCC+STCKE code. STCKE command and data format:
+	 * z/Architecture - Principles of Operation
+	 * http://publibz.boulder.ibm.com/epubs/pdf/dz9zr007.pdf
+	 *
+	 * The current value of bits 0-103 of the TOD clock is stored in bytes
+	 * 1-13 of the sixteen-byte output:
+	 *
+	 * bits 0-7: zeros (reserved for future extention)
+	 * bits 8-111: TOD Clock value
+	 * bits 112-127: Programmable Field
+	 *
+	 * Output bit 59 (TOD-Clock bit 51) effectively increments every
+	 * microsecond. Bits 60 to 111 of STCKE output are fractions of
+	 * a miscrosecond: bit 59 is 1.0us, bit 60 is .5us, bit 61 is .25us,
+	 * bit 62 is .125us, bit 63 is 62.5ns, etc.
+	 *
+	 * Some of these bits can be implemented, some not. 64 bits of
+	 * the TOD clock are implemented usually nowadays, these are
+	 * bits 8-71 of the output.
+	 *
+	 * The stepping value of TOD-clock bit position 63, if implemented,
+	 * is 2^-12 microseconds, or approximately 244 picoseconds. This value
+	 * is called a clock unit.
+	 */
+
+	uint8_t clk[16];
+
+	__asm__ __volatile__("stcke %0" : "=Q" (clk) : : "cc");
+
+	/* s390x is big-endian, so just perfom a byte-by-byte copy */
+	*out = *(uint64_t *)(clk + 1);
+}
+
+#elif defined(__powerpc)
+/*
+ * Uncomment this for newer PPC CPUs
+ * Newer PPC CPUs do not support mftbu/mftb
+ * these instructions were obsoleted and replaced by
+ * mfspr.  special processor registers 268 and 269 are the
+ * ones we want.
+ */
+ /* #define POWER_PC_USE_NEW_INSTRUCTIONS */
+
+/* taken from http://www.ecrypt.eu.org/ebats/cpucycles.html */
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	unsigned long high;
+	unsigned long low;
+	unsigned long newhigh;
+	uint64_t result;
+#ifdef POWER_PC_USE_NEW_INSTRUCTIONS /* Newer PPC CPUs do not support mftbu/mftb */
+	__asm__ __volatile__(
+		"Lcpucycles:mfspr %0, 269;mfspr %1, 268;mfspr %2, 269;cmpw %0,%2;bne Lcpucycles"
+		: "=r" (high), "=r" (low), "=r" (newhigh)
+		);
+#else
+	__asm__ __volatile__(
+		"Lcpucycles:mftbu %0;mftb %1;mftbu %2;cmpw %0,%2;bne Lcpucycles"
+		: "=r" (high), "=r" (low), "=r" (newhigh)
+		);
+#endif
+	result = high;
+	result <<= 32;
+	result |= low;
+	*out = result;
+}
+
+#else /* (__x86_64__) || (__i386__) || (__aarch64__) || (__s390x__) || (__powerpc) */
+
+static inline void jent_get_nstime(uint64_t *out)
+{
+	/*
+	 * OSX does not have clock_gettime -- taken from
+	 * http://developer.apple.com/library/mac/qa/qa1398/_index.html
+	 */
+# ifdef __MACH__
+	*out = mach_absolute_time();
+# elif _AIX
+	/*
+	 * clock_gettime() on AIX returns a timer value that increments in
+	 * steps of 1000
+	 */
+	uint64_t tmp = 0;
+	timebasestruct_t aixtime;
+	read_real_time(&aixtime, TIMEBASE_SZ);
+	time_base_to_time(&aixtime, TIMEBASE_SZ);
+	tmp = (uint64_t)aixtime.tb_high * 1000000000UL;
+	tmp += (uint64_t)aixtime.tb_low;
+	*out = tmp;
+# else /* __MACH__ */
+	/* we could use CLOCK_MONOTONIC(_RAW), but with CLOCK_REALTIME
+	 * we get some nice extra entropy once in a while from the NTP actions
+	 * that we want to use as well... though, we do not rely on that
+	 * extra little entropy */
+	uint64_t tmp = 0;
+	struct timespec time;
+	if (clock_gettime(CLOCK_REALTIME, &time) == 0) {
+		tmp = ((uint64_t)time.tv_sec & 0xFFFFFFFF) * 1000000000UL;
+		tmp = tmp + (uint64_t)time.tv_nsec;
+	}
+	*out = tmp;
+# endif /* __MACH__ */
+}
+
+#endif /* (__x86_64__) || (__i386__) || (__aarch64__) */
+
+static inline void jent_memset_secure(void *s, size_t n)
+{
+#if (defined(AWSLC) || defined(OPENSSL))
+	OPENSSL_cleanse(s, n);
+#else
+	memset(s, 0, n);
+	__asm__ __volatile__("" : : "r" (s) : "memory");
+#endif
+}
+
+static inline void *jent_zalloc(size_t len)
+{
+	#define JENT_BUILD_BUG_ON(condition) ((void)sizeof(char[1 - 2*!!(condition)]))
+	#define JENT_IS_POWER_OF_2(n) (JENT_BUILD_BUG_ON((n & (n - 1)) != 0))
+
+	void *tmp = NULL;
+
+#ifdef LIBGCRYPT
+	/* Set the maximum usable locked memory to 2 MiB at fist call.
+	 *
+	 * You may have to adapt or delete this, if you
+	 * also use libgcrypt at other places in your software!
+	 */
+	if (!gcry_control (GCRYCTL_INITIALIZATION_FINISHED_P)) {
+		gcry_control(GCRYCTL_INIT_SECMEM, JENT_SECURE_MEMORY_SIZE_MAX, 0);
+		gcry_control(GCRYCTL_INITIALIZATION_FINISHED, 0);
+	}
+	/* When using the libgcrypt secure memory mechanism, all precautions
+	 * are taken to protect our state. If the user disables secmem during
+	 * runtime, it is his decision and we thus try not to overrule his
+	 * decision for less memory protection. */
+#define CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+	tmp = gcry_xmalloc_secure(len);
+#elif defined(AWSLC)
+	tmp = OPENSSL_malloc(len);
+#elif defined(OPENSSL)
+	/* We only call secure malloc initialization here,
+	 * if not already done. The 2 MiB max. reserved here
+	 * are sufficient for jitterentropy but probably
+	 * too small for a whole application doing crypto
+	 * operations with OpenSSL.
+	 *
+	 * Both min and max value must be power of 2.
+	 * min must be smaller than max.
+	 *
+	 * May preallocate more before making the first
+	 * call into jitterentropy!*/
+	JENT_IS_POWER_OF_2(JENT_SECURE_MEMORY_SIZE_MAX);
+	if (CRYPTO_secure_malloc_initialized() ||
+	    CRYPTO_secure_malloc_init(JENT_SECURE_MEMORY_SIZE_MAX, 32)) {
+		tmp = OPENSSL_secure_malloc(len);
+	}
+#define CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+	/* If secure memory was not available, OpenSSL
+	 * falls back to "normal" memory. So double check. */
+	if (tmp && !CRYPTO_secure_allocated(tmp)) {
+		OPENSSL_secure_free(tmp);
+		tmp = NULL;
+	}
+
+#elif defined(__linux__) || defined(__FreeBSD__) || defined(__OpenBSD__) || defined(__NetBSD__) || defined(__APPLE__)
+	tmp = malloc(len);
+	if (!tmp)
+		return NULL;
+	/*
+	 * prevent paging out of the memory state to swap space
+	 * if this fails, check the current memory lock limits
+	 * and capabilities (e.g. RLIMIT_MEMLOCK and CAP_IPC_LOCK)
+	 */
+#ifndef JENT_CONF_RELAX_MLOCK
+#define CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+	if (mlock(tmp, len)) {
+#else
+	/*
+	 * use this only for CI or restricted containers if not possible
+	 * otherwise
+	 */
+	if (mlock(tmp, len) && errno != EPERM && errno != EAGAIN) {
+#endif
+		free(tmp);
+		return NULL;
+	}
+
+#else /* LIBGCRYPT */
+
+	/* we have no secure memory allocation! Hence
+	 * we do not set CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY */
+	tmp = malloc(len);
+
+#endif /* LIBGCRYPT */
+
+	if(NULL != tmp)
+		jent_memset_secure(tmp, len);
+	return tmp;
+
+#undef JENT_IS_POWER_OF_2
+#undef JENT_BUILD_BUG_ON
+}
+
+static inline void jent_zfree(void *ptr, size_t len)
+{
+#ifdef LIBGCRYPT
+	/* gcry_free automatically wipes memory allocated with
+	 * gcry_(x)malloc_secure */
+	(void) len;
+	gcry_free(ptr);
+
+#elif defined(AWSLC)
+	/* AWS-LC stores the length of allocated memory internally and automatically wipes it in OPENSSL_free */
+	(void) len;
+	OPENSSL_free(ptr);
+
+#elif defined(OPENSSL)
+	OPENSSL_cleanse(ptr, len);
+	OPENSSL_secure_free(ptr);
+
+#elif defined(__linux__) || defined(__FreeBSD__) || defined(__OpenBSD__) || defined(__NetBSD__) || defined(__APPLE__)
+	/* while memory returned to the OS is automatically unlocked,
+	 * it is not known how long libc keeps this memory cached
+	 * internally therefore its more robust to nevertheless
+	 * unlock here. */
+	munlock(ptr, len);
+	jent_memset_secure(ptr, len);
+	free(ptr);
+
+#else
+	jent_memset_secure(ptr, len);
+	free(ptr);
+#endif /* LIBGCRYPT */
+}
+
+static inline int jent_fips_enabled(void)
+{
+#ifdef LIBGCRYPT
+	return gcry_fips_mode_active();
+#elif defined(AWSLC)
+	return FIPS_mode();
+#elif defined(OPENSSL)
+	return EVP_default_properties_is_fips_enabled(NULL);
+#else
+#define FIPS_MODE_SWITCH_FILE "/proc/sys/crypto/fips_enabled"
+	char buf[2] = "0";
+	int fd = 0;
+	ssize_t rlen;
+
+	if ((fd = open(FIPS_MODE_SWITCH_FILE, O_RDONLY)) >= 0) {
+		do {
+			rlen = read(fd, buf, sizeof(buf));
+		} while (rlen < 0 && errno == EINTR);
+		close(fd);
+		if (rlen <= 0)
+			return 0;
+	}
+	if (buf[0] == '1')
+		return 1;
+	else
+		return 0;
+#endif
+}
+
+static inline long jent_ncpu(void)
+{
+#if defined(_POSIX_SOURCE) || defined(__APPLE__)
+	long ncpu = sysconf(_SC_NPROCESSORS_ONLN);
+
+	if (ncpu == -1)
+		return -errno;
+
+	if (ncpu == 0)
+		return -EFAULT;
+
+	return ncpu;
+#else
+	return 1;
+#endif
+}
+
+#ifdef __linux__
+
+# if defined(_SC_LEVEL1_DCACHE_SIZE) &&					\
+     defined(_SC_LEVEL2_CACHE_SIZE) &&					\
+     defined(_SC_LEVEL3_CACHE_SIZE)
+
+static inline void jent_get_cachesize_sysconf(long *l1, long *l2, long *l3)
+{
+	*l1 = sysconf(_SC_LEVEL1_DCACHE_SIZE);
+	*l2 = sysconf(_SC_LEVEL2_CACHE_SIZE);
+	*l3 = sysconf(_SC_LEVEL3_CACHE_SIZE);
+}
+
+# else
+
+static inline void jent_get_cachesize_sysconf(long *l1, long *l2, long *l3)
+{
+	*l1 = 0;
+	*l2 = 0;
+	*l3 = 0;
+}
+# endif
+
+static inline void jent_get_cachesize_sysfs(long *l1, long *l2, long *l3)
+{
+#define JENT_SYSFS_CACHE_DIR "/sys/devices/system/cpu/cpu0/cache"
+	long val;
+	unsigned int i;
+	char buf[10], file[50];
+	int fd = 0;
+	ssize_t rlen;
+
+	/* Iterate over all caches */
+	for (i = 0; i < 4; i++) {
+		unsigned int shift = 0;
+		char *ext, *endptr;
+
+		/*
+		 * Check the cache type - we are only interested in Unified
+		 * and Data caches.
+		 */
+		memset(buf, 0, sizeof(buf));
+		snprintf(file, sizeof(file), "%s/index%u/type",
+			 JENT_SYSFS_CACHE_DIR, i);
+		fd = open(file, O_RDONLY);
+		if (fd < 0)
+			continue;
+		do {
+			rlen = read(fd, buf, sizeof(buf));
+		} while (rlen < 0 && errno == EINTR);
+		close(fd);
+		if (rlen <= 0)
+			continue;
+		buf[sizeof(buf) - 1] = '\0';
+
+		if (strncmp(buf, "Data", 4) && strncmp(buf, "Unified", 7))
+			continue;
+
+		/* Get size of cache */
+		memset(buf, 0, sizeof(buf));
+		snprintf(file, sizeof(file), "%s/index%u/size",
+			 JENT_SYSFS_CACHE_DIR, i);
+
+		fd = open(file, O_RDONLY);
+		if (fd < 0)
+			continue;
+		do {
+			rlen = read(fd, buf, sizeof(buf));
+		} while (rlen < 0 && errno == EINTR);
+		close(fd);
+		if (rlen <= 0)
+			continue;
+		buf[sizeof(buf) - 1] = '\0';
+
+		ext = strstr(buf, "K");
+		if (ext) {
+			shift = 10;
+			*ext = '\0';
+		} else {
+			ext = strstr(buf, "M");
+			if (ext) {
+				shift = 20;
+				*ext = '\0';
+			}
+		}
+
+		errno = 0;
+		val = strtol(buf, &endptr, 10);
+		if (errno != 0 || endptr == buf || val <= 0 || val == LONG_MAX)
+			continue;
+		val <<= shift;
+
+		if (!*l1)
+			*l1 = val;
+		else if (!*l2)
+			*l2 = val;
+		else {
+			*l3 = val;
+			break;
+		}
+	}
+#undef JENT_SYSFS_CACHE_DIR
+}
+
+#endif
+
+#ifdef __APPLE__
+
+static inline void jent_get_cachesize_sysconf(long *l1, long *l2, long *l3)
+{
+	size_t size;
+
+	size = sizeof(*l1);
+	if (sysctlbyname("hw.l1dcachesize", l1, &size, NULL, 0) != 0) {
+		*l1 = 0;
+	}
+
+	size = sizeof(*l2);
+	if (sysctlbyname("hw.l2cachesize", l2, &size, NULL, 0) != 0) {
+		*l2 = 0;
+	}
+
+	size = sizeof(*l3);
+	if (sysctlbyname("hw.l3cachesize", l3, &size, NULL, 0) != 0) {
+		*l3 = 0;
+	}
+}
+
+#endif
+
+#if defined(__linux__) || defined(__APPLE__)
+
+static inline uint32_t jent_cache_size_to_memory(long l1, long l2, long l3,
+						 int all_caches)
+{
+	uint32_t cache_size = 0;
+
+	/* Cache size reported by system */
+	if (l1 > 0)
+		cache_size += (uint32_t)l1;
+	if (all_caches) {
+		if (l2 > 0)
+			cache_size += (uint32_t)l2;
+		if (l3 > 0)
+			cache_size += (uint32_t)l3;
+	}
+
+	/* Force the output_size to be of the form (bounding_power_of_2 - 1). */
+	cache_size |= (cache_size >> 1);
+	cache_size |= (cache_size >> 2);
+	cache_size |= (cache_size >> 4);
+	cache_size |= (cache_size >> 8);
+	cache_size |= (cache_size >> 16);
+
+	return cache_size;
+}
+
+static inline uint32_t jent_cache_size_roundup(int all_caches)
+{
+	uint32_t cache_size = 0;
+
+	long l1 = 0, l2 = 0, l3 = 0;
+
+	jent_get_cachesize_sysconf(&l1, &l2, &l3);
+
+	cache_size = jent_cache_size_to_memory(l1, l2, l3, all_caches);
+	#ifdef __linux__
+	if (cache_size == 0) {
+		jent_get_cachesize_sysfs(&l1, &l2, &l3);
+		cache_size = jent_cache_size_to_memory(l1, l2, l3,
+							all_caches);
+
+		if (cache_size == 0)
+			return 0;
+	}
+	#endif
+
+	/*
+	 * Make the output_size the smallest power of 2 strictly
+	 * greater than cache_size.
+	 */
+	cache_size++;
+
+	return cache_size;
+}
+
+#else /* __linux__ || __APPLE__ */
+
+static inline uint32_t jent_cache_size_roundup(int all_caches)
+{
+	(void)all_caches;
+	return 0;
+}
+
+#endif /* __linux__ || __APPLE__ */
+
+static inline void jent_yield(void)
+{
+	sched_yield();
+}
+
+/* --- helpers needed in user space -- */
+
+static inline uint64_t rol64(uint64_t x, int n)
+{
+	return ( (x << (n&(64-1))) | (x >> ((64-n)&(64-1))) );
+}
+
+#endif /* _JITTERENTROPY_BASE_USER_H */
diff --git a/jitterentropy.h b/jitterentropy.h
new file mode 100644
index 00000000000..f935c09fdaf
--- /dev/null
+++ b/jitterentropy.h
@@ -0,0 +1,303 @@
+/*
+ * Non-physical true random number generator based on timing jitter.
+ *
+ * Copyright Stephan Mueller <smueller@chronox.de>, 2014 - 2026
+ *
+ * License
+ * =======
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, and the entire permission notice in its entirety,
+ *    including the disclaimer of warranties.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. The name of the author may not be used to endorse or promote
+ *    products derived from this software without specific prior
+ *    written permission.
+ *
+ * ALTERNATIVELY, this product may be distributed under the terms of
+ * the GNU General Public License, in which case the provisions of the GPL are
+ * required INSTEAD OF the above restrictions.  (This clause is
+ * necessary due to a potential bad interaction between the GPL and
+ * the restrictions contained in a BSD-style copyright.)
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef _JITTERENTROPY_H
+#define _JITTERENTROPY_H
+
+#if defined(_MSC_VER) || defined(__MINGW32__)
+#include "arch/jitterentropy-base-windows.h"
+#else
+#include "jitterentropy-base-user.h"
+#endif
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ * API / ABI incompatible changes, functional changes that require consumer to
+ * be updated (as long as this number is zero, the API is not considered stable
+ * and can change without a bump of the major version).
+ */
+#define JENT_MAJVERSION 3
+
+/*
+ * API compatible, ABI may change, functional enhancements only, consumer can be
+ * left unchanged if enhancements are not considered.
+ */
+#define JENT_MINVERSION 7
+
+/*
+ * API / ABI compatible, no functional changes, no enhancements, bug fixes only.
+ * Also, the entropy collection is not changed in any way that would necessitate
+ * a re-assessment.
+ */
+#define JENT_PATCHLEVEL 0
+
+#define JENT_VERSION (JENT_MAJVERSION * 1000000 + \
+		      JENT_MINVERSION * 10000 + \
+		      JENT_PATCHLEVEL * 100)
+
+/* -- BEGIN Main interface functions -- */
+/* Flags that can be used to initialize the RNG */
+#define JENT_DISABLE_STIR (1<<0) 	/* UNUSED */
+#define JENT_DISABLE_UNBIAS (1<<1) 	/* UNUSED */
+#define JENT_DISABLE_MEMORY_ACCESS (1<<2) /* Disable memory access for more
+					     entropy, saves MEMORY_SIZE RAM for
+					     entropy collector */
+#define JENT_FORCE_INTERNAL_TIMER (1<<3)  /* Force the use of the internal
+					     timer */
+#define JENT_DISABLE_INTERNAL_TIMER (1<<4)  /* Disable the potential use of
+					       the internal timer. */
+#define JENT_FORCE_FIPS (1<<5)		  /* Force FIPS compliant mode
+					     including full SP800-90B
+					     compliance. */
+#define JENT_NTG1 (1<<6) /* AIS 20/31 NTG.1 compliance */
+#define JENT_CACHE_ALL (1<<7) /* Shall size of all caches be used to
+				 automatically determine the memory size for the
+				 memory access? By default it is only the L1
+				 cache size. */
+
+/* Flags field limiting the amount of memory to be used for memory access */
+#define JENT_FLAGS_TO_MEMSIZE_SHIFT	27
+#define JENT_FLAGS_TO_MAX_MEMSIZE(val)	((val) >> JENT_FLAGS_TO_MEMSIZE_SHIFT)
+#define JENT_MAX_MEMSIZE_TO_FLAGS(val)	((val) << JENT_FLAGS_TO_MEMSIZE_SHIFT)
+#define JENT_MAX_MEMSIZE_1kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 1))
+#define JENT_MAX_MEMSIZE_2kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 2))
+#define JENT_MAX_MEMSIZE_4kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 3))
+#define JENT_MAX_MEMSIZE_8kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 4))
+#define JENT_MAX_MEMSIZE_16kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 5))
+#define JENT_MAX_MEMSIZE_32kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 6))
+#define JENT_MAX_MEMSIZE_64kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 7))
+#define JENT_MAX_MEMSIZE_128kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 8))
+#define JENT_MAX_MEMSIZE_256kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C( 9))
+#define JENT_MAX_MEMSIZE_512kB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(10))
+#define JENT_MAX_MEMSIZE_1MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(11))
+#define JENT_MAX_MEMSIZE_2MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(12))
+#define JENT_MAX_MEMSIZE_4MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(13))
+#define JENT_MAX_MEMSIZE_8MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(14))
+#define JENT_MAX_MEMSIZE_16MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(15))
+#define JENT_MAX_MEMSIZE_32MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(16))
+#define JENT_MAX_MEMSIZE_64MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(17))
+#define JENT_MAX_MEMSIZE_128MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(18))
+#define JENT_MAX_MEMSIZE_256MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(19))
+#define JENT_MAX_MEMSIZE_512MB		JENT_MAX_MEMSIZE_TO_FLAGS(UINT32_C(20))
+#define JENT_MAX_MEMSIZE_MAX		JENT_MAX_MEMSIZE_512MB
+#define JENT_MAX_MEMSIZE_MASK		JENT_MAX_MEMSIZE_TO_FLAGS(0xffffffff)
+/*
+ * We start at 1kB -> offset is log2(1024) - 1 as the flag value above is added
+ * to this offset.
+ */
+#define JENT_MAX_MEMSIZE_OFFSET		9
+
+/* Flags field defining the hash loop */
+#define JENT_FLAGS_TO_HASHLOOP_SHIFT	24
+#define JENT_HASHLOOP_TO_FLAGS(val)	((val) << JENT_FLAGS_TO_HASHLOOP_SHIFT)
+#define JENT_MAX_HASHLOOP_MASK		JENT_HASHLOOP_TO_FLAGS(0x7)
+#define JENT_FLAGS_TO_HASHLOOP(val)	(((val) >> JENT_FLAGS_TO_HASHLOOP_SHIFT)\
+					 & 0x7)
+#define JENT_HASHLOOP_1			JENT_HASHLOOP_TO_FLAGS(UINT32_C(0))
+#define JENT_HASHLOOP_2			JENT_HASHLOOP_TO_FLAGS(UINT32_C(1))
+#define JENT_HASHLOOP_4			JENT_HASHLOOP_TO_FLAGS(UINT32_C(2))
+#define JENT_HASHLOOP_8			JENT_HASHLOOP_TO_FLAGS(UINT32_C(3))
+#define JENT_HASHLOOP_16		JENT_HASHLOOP_TO_FLAGS(UINT32_C(4))
+#define JENT_HASHLOOP_32		JENT_HASHLOOP_TO_FLAGS(UINT32_C(5))
+#define JENT_HASHLOOP_64		JENT_HASHLOOP_TO_FLAGS(UINT32_C(6))
+#define JENT_HASHLOOP_128		JENT_HASHLOOP_TO_FLAGS(UINT32_C(7))
+#define JENT_MAX_HASHLOOP		JENT_HASHLOOP_128
+
+#ifdef JENT_PRIVATE_COMPILE
+# define JENT_PRIVATE_STATIC static
+#else /* JENT_PRIVATE_COMPILE */
+#if defined(_MSC_VER)
+#define JENT_PRIVATE_STATIC __declspec(dllexport)
+#else
+#define JENT_PRIVATE_STATIC __attribute__((visibility("default")))
+#endif
+#endif
+
+#if defined(__MINGW32__) || defined(__APPLE__) || defined(__OpenBSD__) || defined(__FreeBSD__) || defined(__NetBSD__)
+#define JENT_PTHREAD
+#endif
+
+/* Forward declaration of opaque value */
+struct rand_data;
+
+/* Number of low bits of the time value that we want to consider */
+/* get raw entropy */
+JENT_PRIVATE_STATIC
+ssize_t jent_read_entropy(struct rand_data *ec, char *data, size_t len);
+JENT_PRIVATE_STATIC
+ssize_t jent_read_entropy_safe(struct rand_data **ec, char *data, size_t len);
+/* initialize an instance of the entropy collector */
+JENT_PRIVATE_STATIC
+struct rand_data *jent_entropy_collector_alloc(unsigned int osr,
+	       				       unsigned int flags);
+/* clearing of entropy collector */
+JENT_PRIVATE_STATIC
+void jent_entropy_collector_free(struct rand_data *entropy_collector);
+
+/* initialization of entropy collector */
+JENT_PRIVATE_STATIC
+int jent_entropy_init(void);
+JENT_PRIVATE_STATIC
+int jent_entropy_init_ex(unsigned int osr, unsigned int flags);
+
+/*
+ * Set a callback to run on health failure in FIPS mode.
+ * This function will take an action determined by the caller.
+ */
+typedef void (*jent_fips_failure_cb)(struct rand_data *ec,
+				     unsigned int health_failure);
+JENT_PRIVATE_STATIC
+int jent_set_fips_failure_callback(jent_fips_failure_cb cb);
+
+/* return version number of core library */
+JENT_PRIVATE_STATIC
+unsigned int jent_version(void);
+
+/* print out human-readable status of the Jitter RNG (JSON) */
+JENT_PRIVATE_STATIC
+int jent_status(const struct rand_data *ec, char *buf, size_t buflen);
+
+/* return secure memory support, must be done
+ * in jitterentropy itself, as users may not define
+ * a crypto library and so the define in jitterentropy-base-user.h
+ * is not set for them. */
+JENT_PRIVATE_STATIC
+int jent_secure_memory_supported(void);
+
+/**
+ * Function pointer data structure to register an external thread handler
+ * used for the timer-less mode of the Jitter RNG.
+ *
+ * The external caller provides these function pointers to handle the
+ * management of the timer thread that is spawned by the Jitter RNG.
+ *
+ * @var jent_notime_init This function is intended to initialize the threading
+ *	support. All data that is required by the threading code must be
+ *	held in the data structure ctx. The Jitter RNG maintains the
+ *	data structure and uses it for every invocation of the following calls.
+ *
+ * @var jent_notime_fini This function shall terminate the threading support.
+ *	The function must dispose of all memory and resources used for the
+ *	threading operation. It must also dispose of the ctx memory.
+ *
+ * @var jent_notime_start This function is called when the Jitter RNG wants
+ *	to start a thread. Besides providing a pointer to the ctx
+ *	allocated during initialization time, the Jitter RNG provides a
+ *	pointer to the function the thread shall execute and the argument
+ *	the function shall be invoked with. These two parameters have the
+ *	same purpose as the trailing two parameters of pthread_create(3).
+ *
+ * @var jent_notime_stop This function is invoked by the Jitter RNG when the
+ *	thread should be stopped. Note, the Jitter RNG intends to start/stop
+ *	the thread frequently.
+ *
+ * An example implementation is found in the Jitter RNG itself with its
+ * default thread handler of jent_notime_thread_builtin.
+ *
+ * If the caller wants to register its own thread handler, it must be done
+ * with the API call jent_entropy_switch_notime_impl as the first
+ * call to interact with the Jitter RNG, even before jent_entropy_init.
+ * After jent_entropy_init is called, changing of the threading implementation
+ * is not allowed.
+ */
+struct jent_notime_thread {
+	int (*jent_notime_init)(void **ctx);
+	void (*jent_notime_fini)(void *ctx);
+	int (*jent_notime_start)(void *ctx,
+#ifdef JENT_PTHREAD
+		void *(*start_routine) (void *), void *arg);
+#else
+		int (*start_routine)(void *), void *arg);
+#endif
+	void (*jent_notime_stop)(void *ctx);
+};
+
+/* Set a different thread handling logic for the notimer support */
+JENT_PRIVATE_STATIC
+int jent_entropy_switch_notime_impl(struct jent_notime_thread *new_thread);
+/* -- END of Main interface functions -- */
+
+/* -- BEGIN timer-less threading support functions to prevent code dupes -- */
+JENT_PRIVATE_STATIC
+int jent_notime_init(void **ctx);
+
+JENT_PRIVATE_STATIC
+void jent_notime_fini(void *ctx);
+/* -- END timer-less threading support functions to prevent code dupes -- */
+
+/* -- BEGIN error codes for init function -- */
+#define ENOTIME  	1 /* Timer service not available */
+#define ECOARSETIME	2 /* Timer too coarse for RNG */
+#define ENOMONOTONIC	3 /* Timer is not monotonic increasing */
+#define EMINVARIATION	4 /* Timer variations too small for RNG */
+#define EVARVAR		5 /* Timer does not produce variations of variations
+			     (2nd derivation of time is zero) */
+#define EMINVARVAR	6 /* Timer variations of variations is too small */
+#define EPROGERR	7 /* Programming error */
+#define ESTUCK		8 /* Too many stuck results during init. */
+#define EHEALTH		9 /* Health test failed during initialization */
+#define ERCT		10 /* RCT failed during initialization */
+#define EHASH		11 /* Hash self test failed */
+#define EMEM		12 /* Can't allocate memory for initialization */
+#define EGCD		13 /* GCD self-test failed */
+/* -- END error codes for init function -- */
+
+/* -- BEGIN error masks for health tests -- */
+#define JENT_RCT_FAILURE	1 /* Failure in RCT health test. */
+#define JENT_APT_FAILURE	2 /* Failure in APT health test. */
+#define JENT_LAG_FAILURE	4 /* Failure in Lag predictor health test. */
+#define JENT_RCT_MEM_FAILURE	8 /* Failure in RCT with memory health test. */
+#define JENT_PERMANENT_FAILURE_SHIFT	16
+#define JENT_PERMANENT_FAILURE(x)	((x) << JENT_PERMANENT_FAILURE_SHIFT)
+#define JENT_RCT_FAILURE_PERMANENT	JENT_PERMANENT_FAILURE(JENT_RCT_FAILURE)
+#define JENT_APT_FAILURE_PERMANENT	JENT_PERMANENT_FAILURE(JENT_APT_FAILURE)
+#define JENT_LAG_FAILURE_PERMANENT	JENT_PERMANENT_FAILURE(JENT_LAG_FAILURE)
+#define JENT_RCT_MEM_FAILURE_PERMANENT	JENT_PERMANENT_FAILURE(JENT_RCT_MEM_FAILURE)
+/* -- END error masks for health tests -- */
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* _JITTERENTROPY_H */
diff --git a/src/jitterentropy-base.c b/src/jitterentropy-base.c
new file mode 100644
index 00000000000..a3066e08f12
--- /dev/null
+++ b/src/jitterentropy-base.c
@@ -0,0 +1,1015 @@
+/*
+ * Non-physical true random number generator based on timing jitter.
+ *
+ * Copyright Stephan Mueller <smueller@chronox.de>, 2014 - 2026
+ *
+ * Design
+ * ======
+ *
+ * See documentation in doc/ folder.
+ *
+ * Interface
+ * =========
+ *
+ * See documentation in jitterentropy(3) man page.
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include "jitterentropy-base.h"
+#include "jitterentropy-gcd.h"
+#include "jitterentropy-health.h"
+#include "jitterentropy-internal.h"
+#include "jitterentropy-noise.h"
+#include "jitterentropy-timer.h"
+#include "jitterentropy-sha3.h"
+
+/***************************************************************************
+ * Jitter RNG Static Definitions
+ *
+ * None of the following should be altered
+ ***************************************************************************/
+
+#ifdef __OPTIMIZE__
+ #error "The CPU Jitter random number generator must not be compiled with optimizations. See documentation. Use the compiler switch -O0 for compiling jitterentropy.c."
+#endif
+
+/*
+ * JENT_POWERUP_TESTLOOPCOUNT needs some loops to identify edge
+ * systems. 100 is definitely too little.
+ *
+ * SP800-90B requires at least 1024 initial test cycles.
+ */
+#define JENT_POWERUP_TESTLOOPCOUNT 1024
+
+/*
+ * ensure_osr_is_at_least_minimal ensures that the over sampling rate is, at
+ * minimum, JENT_MIN_OSR.
+ *
+ * @return returns the argument current_osr if equal to or larger than
+ * JENT_MIN_OSR otherwise, returns JENT_MIN_OSR.
+ */
+static unsigned int ensure_osr_is_at_least_minimal(unsigned int current_osr)
+{
+	if (current_osr < JENT_MIN_OSR)
+		return (unsigned int) JENT_MIN_OSR;
+	else
+		return current_osr;
+}
+
+/**
+ * jent_version() - Return machine-usable version number of jent library
+ *
+ * The function returns a version number that is monotonic increasing
+ * for newer versions. The version numbers are multiples of 100. For example,
+ * version 1.2.3 is converted to 1020300 -- the last two digits are reserved
+ * for future use.
+ *
+ * The result of this function can be used in comparing the version number
+ * in a calling program if version-specific calls need to be make.
+ *
+ * @return Version number of jitterentropy library
+ */
+JENT_PRIVATE_STATIC
+unsigned int jent_version(void)
+{
+	return JENT_VERSION;
+}
+
+/*
+ * jent_secure_memory_supported() - Return if secure memory is used
+ *
+ * Secure memory uses guard pages, swap protection and zeroize on
+ * free.
+ */
+JENT_PRIVATE_STATIC
+int jent_secure_memory_supported(void)
+{
+#ifdef CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+	return 1;
+#else
+	return 0;
+#endif
+}
+
+/***************************************************************************
+ * Helper
+ ***************************************************************************/
+
+/* Calculate log2 of given value assuming that the value is a power of 2 */
+static inline unsigned int jent_log2_simple(unsigned int val)
+{
+	unsigned int idx = 0;
+
+	while (val >>= 1)
+		idx++;
+	return idx;
+}
+
+/*
+ * Obtain memory size to allocate for memory access variations.
+ *
+ * The maximum variations we can get from the memory access is when we allocate
+ * a bit more memory than we have as data cache. But allocating as much
+ * memory as we have as data cache might strain the resources on the system
+ * more than necessary.
+ *
+ * On a lot of systems it is not necessary to need so much memory as the
+ * variations coming from the general Jitter RNG execution commonly provide
+ * large amount of variations.
+ *
+ * Thus, the default is:
+ * * size provided by the caller, or
+ * * cache information * (1 << JENT_CACHE_SHIFT_BITS) where by default
+ *   only L1 cache size is uzed or with JENT_CACHE_ALL all caches are used
+ *   to determine the memory size, or
+ * * 1 << JENT_DEFAULT_MEMORY_BITS
+ *
+ * All is capped by JENT_MAX_MEMSIZE_MAX
+ */
+static inline unsigned int jent_update_memsize(unsigned int flags,
+					       unsigned int inc)
+{
+	unsigned int global_max = JENT_FLAGS_TO_MAX_MEMSIZE(
+							JENT_MAX_MEMSIZE_MAX);
+	unsigned int max;
+
+	max = JENT_FLAGS_TO_MAX_MEMSIZE(flags);
+
+	if (!max) {
+		/*
+		 * The safe starting value is the cache size increased by the
+		 * multiplicator.
+		 */
+		max = jent_log2_simple(jent_cache_size_roundup(
+						!!(flags & JENT_CACHE_ALL)));
+		if (!max) {
+			max = JENT_DEFAULT_MEMORY_BITS;
+		} else {
+			max += JENT_CACHE_SHIFT_BITS;
+
+			if (!(flags & JENT_CACHE_ALL)) {
+				/*
+				 * We increase the memory size 4-fold. This is
+				 * due to ensure that the memory access
+				 * operation mostly is caused by L1 misses and
+				 * L2 hits.
+				 */
+				max += 2;
+			}
+		}
+
+		/* Adjust offset */
+		max = (max > JENT_MAX_MEMSIZE_OFFSET) ?
+			max - JENT_MAX_MEMSIZE_OFFSET : 0;
+	} else {
+		max += inc;
+	}
+
+	max = (max > global_max) ? global_max : max;
+
+	/* Clear out the max size */
+	flags &= ~JENT_MAX_MEMSIZE_MASK;
+	/* Set the freshly calculated max size */
+	flags |= JENT_MAX_MEMSIZE_TO_FLAGS(max);
+
+	return flags;
+}
+
+static inline unsigned int jent_update_hashloop(unsigned int flags,
+						unsigned int inc)
+{
+	unsigned int global_max = JENT_FLAGS_TO_HASHLOOP(JENT_MAX_HASHLOOP);
+	unsigned int max;
+
+	max = JENT_FLAGS_TO_HASHLOOP(flags);
+	max += inc;
+	max = (max > global_max) ? global_max : max;
+
+	/* Clear out the max size */
+	flags &= ~(unsigned int)JENT_MAX_HASHLOOP_MASK;
+	/* Set the freshly calculated max size */
+	flags |= JENT_HASHLOOP_TO_FLAGS(max);
+
+	return flags;
+}
+
+/***************************************************************************
+ * Random Number Generation
+ ***************************************************************************/
+
+/**
+ * Entry function: Obtain entropy for the caller.
+ *
+ * This function invokes the entropy gathering logic as often to generate
+ * as many bytes as requested by the caller. The entropy gathering logic
+ * creates 64 bit per invocation.
+ *
+ * This function truncates the last 64 bit entropy value output to the exact
+ * size specified by the caller.
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[out] data pointer to buffer for storing random data -- buffer must
+ *	       already exist
+ * @param[in] len size of the buffer, specifying also the requested number of random
+ *	     in bytes
+ *
+ * @return number of bytes returned when request is fulfilled or an error
+ *
+ * The following error codes can occur:
+ *	-1	entropy_collector is NULL
+ *	-2	RCT failed
+ *	-3	APT failed
+ *	-4	The timer cannot be initialized
+ *	-5	LAG failure
+ *	-6	RCT permanent failure
+ *	-7	APT permanent failure
+ *	-8	LAG permanent failure
+ *	-9	RCT with memory failed
+ *	-10	RCT with memory permanent failure
+ */
+JENT_PRIVATE_STATIC
+ssize_t jent_read_entropy(struct rand_data *ec, char *data, size_t len)
+{
+	/*
+	 * Maximum value representable by ssize_t. Use a portable
+	 * definition in case SSIZE_MAX is not available under strict
+	 * C standard modes. It is nevertheless available on POSIX systems.
+	 */
+	static const size_t ssize_max = (size_t)(((size_t)1 << (sizeof(ssize_t) * 8 - 1)) - 1);
+	char *p = data;
+	size_t orig_len;
+	int ret = 0;
+
+	/* check obvious misuse of API */
+	if (!ec || (data == NULL && len > 0))
+		return -1;
+
+	/*
+	 * (hypothetical) edge case: clamp to ssize_t range to prevent
+	 * negative return on cast
+	 */
+	if (len > ssize_max)
+		len = ssize_max;
+	orig_len = len;
+
+	if (jent_notime_settick(ec))
+		return -4;
+
+	while (len > 0) {
+		size_t tocopy;
+		unsigned int health_test_result;
+
+		jent_random_data(ec);
+
+		if ((health_test_result = jent_health_failure(ec))) {
+			if (health_test_result & JENT_RCT_FAILURE_PERMANENT)
+				ret = -6;
+			else if (health_test_result &
+				 JENT_APT_FAILURE_PERMANENT)
+				ret = -7;
+			else if (health_test_result &
+				 JENT_LAG_FAILURE_PERMANENT)
+				ret = -8;
+			else if (health_test_result &
+				 JENT_RCT_MEM_FAILURE_PERMANENT)
+				ret = -10;
+			else if (health_test_result & JENT_RCT_FAILURE)
+				ret = -2;
+			else if (health_test_result & JENT_APT_FAILURE)
+				ret = -3;
+			else if (health_test_result & JENT_RCT_MEM_FAILURE)
+				ret = -9;
+			else
+				ret = -5;
+
+			goto err;
+		}
+
+		if ((DATA_SIZE_BITS / 8) < len)
+			tocopy = (DATA_SIZE_BITS / 8);
+		else
+			tocopy = len;
+
+		jent_read_random_block(ec, p, tocopy);
+
+		len -= tocopy;
+		p += tocopy;
+	}
+
+	/*
+	 * Enhanced backtracking support: At this point, the hash state
+	 * contains the digest of the previous Jitter RNG collection round
+	 * which is inserted there by jent_read_random_block with the SHA
+	 * update operation. At the current code location we completed
+	 * one request for a caller and we do not know how long it will
+	 * take until a new request is sent to us. To guarantee enhanced
+	 * backtracking resistance at this point (i.e. ensure that an attacker
+	 * cannot obtain information about prior random numbers we generated),
+	 * but still stirring the hash state with old data the Jitter RNG
+	 * obtains a new message digest from its state and re-inserts it.
+	 * After this operation, the Jitter RNG state is still stirred with
+	 * the old data, but an attacker who gets access to the memory after
+	 * this point cannot deduce the random numbers produced by the
+	 * Jitter RNG prior to this point.
+	 */
+	/*
+	 * If we use secured memory, where backtracking support may not be
+	 * needed because the state is protected in a different method,
+	 * it is permissible to drop this support. But strongly weigh the
+	 * pros and cons considering that the SHA3 operation is not that
+	 * expensive.
+	 */
+#ifndef CONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+	jent_read_random_block(ec, NULL, 0);
+#endif
+
+err:
+	jent_notime_unsettick(ec);
+	return ret ? ret : (ssize_t)orig_len;
+}
+
+static int jent_health_failure_reset(
+	struct rand_data **ec, struct rand_data *(*alloc)(unsigned int osr,
+							  unsigned int flags))
+{
+	struct rand_data *new_ec;
+	unsigned int osr, flags;
+
+	/* Increment OSR */
+	osr = (*ec)->osr + 1;
+
+	/* Remember flags value */
+	flags = (*ec)->flags;
+
+	/* generic arbitrary cutoff to prevent running "forever" */
+	if (osr > JENT_MAX_OSR)
+		return -1;
+
+	/*
+	 * If the caller did not set any specific maximum value let the Jitter
+	 * RNG increase the maximum memory by one step.
+	 */
+	if (!(*ec)->max_mem_set)
+		flags = jent_update_memsize(flags, 1);
+
+	/* Increment hash loop count by one */
+	flags = jent_update_hashloop(flags, 1);
+
+	/* Perform new health test with updated OSR */
+	while (jent_entropy_init_ex(osr, flags)) {
+		osr++;
+		if (osr > JENT_MAX_OSR)
+			return -1;
+	}
+
+	new_ec = alloc(osr, flags);
+
+	/*
+	 * In case of an error, leave the existing ec state untouched as a
+	 * safety measure. But it is in error state and is of not much use.
+	 */
+	if (!new_ec)
+		return -1;
+
+	/* Remember whether caller configured memory size */
+	new_ec->max_mem_set = !!(*ec)->max_mem_set;
+
+	/*
+	 * Duplicate the state of the health tests to ensure the newly allocated
+	 * state will continue from the current health state.
+	 */
+	jent_apt_duplicate(new_ec, *ec);
+	jent_rct_duplicate(new_ec);
+	jent_lag_duplicate(new_ec, *ec);
+	jent_rct_mem_duplicate(new_ec, *ec);
+
+	jent_entropy_collector_free(*ec);
+	*ec = new_ec;
+
+	return 0;
+}
+
+static struct rand_data *_jent_entropy_collector_alloc(unsigned int osr,
+						       unsigned int flags);
+
+/**
+ * Entry function: Obtain entropy for the caller.
+ *
+ * This is a service function to jent_read_entropy() with the difference
+ * that it automatically re-allocates the entropy collector if a health
+ * test failure is observed. Before reallocation, a new power-on health test
+ * is performed. The allocation of the new entropy collector automatically
+ * increases the OSR by one. This is done based on the idea that a health
+ * test failure indicates that the assumed entropy rate is too high.
+ *
+ * Note the function returns with an health test error if the OSR is
+ * getting too large. If an error is returned by this function, the Jitter RNG
+ * is not safe to be used on the current system.
+ *
+ * @param[in] ec Reference to entropy collector - this is a double pointer as
+ *	    	 The entropy collector may be freed and reallocated.
+ * @param[out] data pointer to buffer for storing random data -- buffer must
+ *	      	    already exist
+ * @param[in] len size of the buffer, specifying also the requested number of
+ *		  random in bytes
+ *
+ * @return see jent_read_entropy()
+ */
+JENT_PRIVATE_STATIC
+ssize_t jent_read_entropy_safe(struct rand_data **ec, char *data, size_t len)
+{
+	/*
+	 * Maximum value representable by ssize_t. Use a portable
+	 * definition in case SSIZE_MAX is not available under strict
+	 * C standard modes. It is nevertheless available on POSIX systems.
+	 */
+	static const size_t ssize_max = (size_t)(((size_t)1 << (sizeof(ssize_t) * 8 - 1)) - 1);
+	char *p = data;
+	size_t orig_len;
+	ssize_t ret = 0;
+
+	/* check obvious misuse of API */
+	if (!ec || (data == NULL && len > 0))
+		return -1;
+
+	/*
+	 * (hypothetical) edge case: clamp to ssize_t range to prevent
+	 * negative return on cast
+	 */
+	if (len > ssize_max)
+		len = ssize_max;
+	orig_len = len;
+
+	while (len > 0) {
+		ret = jent_read_entropy(*ec, p, len);
+
+		switch (ret) {
+			/* Generic errors are returned immediately */
+		case -1:
+		case -4:
+
+			/* Permanent health errors are returned immediately */
+		case -6:
+		case -7:
+		case -8:
+		case -10:
+			return ret;
+
+			/* Intermittent health errors */
+		case -2:
+		case -3:
+		case -5:
+		case -9:
+			/*
+			 * Re-allocate the entropy collector with updated
+			 * OSR, hash loop count and memory size and run
+			 * the startup sequence for NTG.1 again.
+			 *
+			 * If we fail here, the Jitter RNG returns the error.
+			 */
+			if (jent_health_failure_reset(
+				ec, _jent_entropy_collector_alloc))
+				return ret;
+
+			/*
+			 * We are not returning the intermittent errors here.
+			 * If a caller wants them, he should register a callback
+			 * with jent_set_fips_failure_callback.
+			 */
+
+			break;
+
+		default:
+			/* defensive check for uncaught errors */
+			if (ret >= 0) {
+				len -= (size_t)ret;
+				p += (size_t)ret;
+			} else {
+				return -1;
+			}
+		}
+	}
+
+	return (ssize_t)orig_len;
+}
+
+/***************************************************************************
+ * Initialization logic
+ ***************************************************************************/
+
+uint32_t jent_memsize(unsigned int flags)
+{
+	uint32_t memsize = JENT_FLAGS_TO_MAX_MEMSIZE(flags);
+
+	if (memsize == 0) {
+		memsize = JENT_DEFAULT_MEMORY_BITS;
+	} else {
+		memsize = memsize + JENT_MAX_MEMSIZE_OFFSET;
+	}
+
+	memsize = UINT32_C(1) << memsize;
+
+	return memsize;
+}
+
+unsigned int jent_hashloop_cnt(unsigned int flags)
+{
+	unsigned int cnt = JENT_FLAGS_TO_HASHLOOP(flags);
+
+	if (cnt == 0)
+		cnt = JENT_HASH_LOOP_DEFAULT;
+	else
+		cnt = UINT32_C(1) << cnt;
+
+	return cnt;
+}
+
+static int jent_selftest_run = 0;
+
+static struct rand_data
+*jent_entropy_collector_alloc_internal(unsigned int osr, unsigned int flags)
+{
+	struct rand_data *entropy_collector;
+	uint32_t memsize = 0;
+
+	/*
+	 * Requesting disabling and forcing of internal timer
+	 * makes no sense.
+	 */
+	if ((flags & JENT_DISABLE_INTERNAL_TIMER) &&
+	    (flags & JENT_FORCE_INTERNAL_TIMER))
+		return NULL;
+
+	/*
+	 * Ensure over sampling rate is not too low.
+	 */
+	osr = ensure_osr_is_at_least_minimal(osr);
+
+	/*
+	 * Reject too high OSR
+	 */
+	if (osr > JENT_MAX_OSR)
+		return NULL;
+
+	/* Force the self test to be run */
+	if (!jent_selftest_run && jent_entropy_init_ex(osr, flags))
+		return NULL;
+
+	/*
+	 * NTG.1 requires to disable the internal timer.
+	 */
+	if (flags & JENT_NTG1)
+		flags |= JENT_DISABLE_INTERNAL_TIMER;
+
+	/*
+	 * If the initial test code concludes to force the internal timer
+	 * and the user requests it not to be used, do not allocate
+	 * the Jitter RNG instance.
+	 */
+	if (jent_notime_forced() && (flags & JENT_DISABLE_INTERNAL_TIMER))
+		return NULL;
+
+	entropy_collector = jent_zalloc(sizeof(struct rand_data));
+	if (NULL == entropy_collector)
+		return NULL;
+
+	if (!(flags & JENT_DISABLE_MEMORY_ACCESS)) {
+		flags = jent_update_memsize(flags, 0);
+		memsize = jent_memsize(flags);
+		entropy_collector->mem = (unsigned char *)jent_zalloc(memsize);
+		if (entropy_collector->mem == NULL)
+			goto err;
+
+		/*
+		 * Transform the size into a mask - it is assumed that size is
+		 * a power of 2.
+		 */
+		entropy_collector->memmask = memsize - 1;
+		entropy_collector->memaccessloops = JENT_MEM_ACC_LOOP_DEFAULT;
+	}
+
+	/* Set the hash loop count */
+	flags = jent_update_hashloop(flags, 0);
+	entropy_collector->hashloopcnt = jent_hashloop_cnt(flags);
+
+	if (jent_sha3_alloc(&entropy_collector->hash_state))
+		goto err;
+
+	/*
+	 * Initialize the hash state for the XDRBG
+	 */
+	jent_shake256_init(entropy_collector->hash_state);
+
+	if ((flags & JENT_FORCE_FIPS) || jent_fips_enabled()) {
+		/*
+		 * NIST explicitly suggested to use an identical approach
+		 * to the initialization of the conditioner as specified
+		 * for the NTG.1 compliance.
+		 */
+		entropy_collector->startup_state = jent_startup_memory;
+		entropy_collector->fips_enabled = 1;
+	}
+
+	/* Set the oversampling rate */
+	entropy_collector->osr = osr;
+	entropy_collector->flags = flags;
+
+	/*
+	 * BSI AIS 20/31 NTG.1 requires that during startup 2 noise sources
+	 * are sampled where each independently delivers 240 bits of entropy.
+	 * This is ensured by setting the startup state such that the memory
+	 * access is treated independently from the SHA3 operation and both
+	 * must separately deliver the requested amount of entropy.
+	 *
+	 * NTG.1 implies the enabling of the FIPS mode to apply noise source
+	 * oversampling and the enabling of the health tests.
+	 */
+	if (flags & JENT_NTG1) {
+		entropy_collector->startup_state = jent_startup_memory;
+		entropy_collector->fips_enabled = 1;
+	}
+
+	/* Initialize the health tests */
+	jent_health_init(entropy_collector, flags & JENT_NTG1 ?
+					    jent_health_init_type_ntg1 :
+					    jent_health_init_type_common);
+
+	/* Was jent_entropy_init run (establishing the common GCD)? */
+	if (jent_gcd_get(&entropy_collector->jent_common_timer_gcd)) {
+		/*
+		 * It was not. This should probably be an error, but this
+		 * behavior breaks the test code. Set the gcd to a value that
+		 * won't hurt anything.
+		 */
+		entropy_collector->jent_common_timer_gcd = 1;
+	}
+
+	/*
+	 * Use timer-less noise source - note, OSR must be set in
+	 * entropy_collector!
+	 */
+	if (!(flags & JENT_DISABLE_INTERNAL_TIMER)) {
+		if (jent_notime_enable(entropy_collector, flags))
+			goto err;
+	}
+
+	return entropy_collector;
+
+err:
+	jent_entropy_collector_free(entropy_collector);
+	return NULL;
+}
+
+static struct rand_data *_jent_entropy_collector_alloc(unsigned int osr,
+						       unsigned int flags)
+{
+	struct rand_data *ec = jent_entropy_collector_alloc_internal(osr,
+								     flags);
+
+	if (!ec)
+		return ec;
+
+	/* fill the data pad with non-zero values */
+	if (jent_notime_settick(ec)) {
+		jent_entropy_collector_free(ec);
+		return NULL;
+	}
+
+	/*
+	 * Assure, that we always have 512 bits (NTG.1 / FIPS compliance due to
+	 * startup_state is set to 2) or 256 bits (other cases) entropy in
+	 * our hash state before outputting a block by adding at least 256 bits
+	 * before first usage. 512 bits are always transferred to the next state
+	 * before the actual generation of random numbers to be returned to the
+	 * caller. The size is due to the XDRBG state variable.
+	 *
+	 * For NTG.1: already perform the startup stages guaranteeing the
+	 * invocation of 2 noise sources each delivering 240 bits of entropy
+	 * at least at this point.
+	 */
+	do {
+		jent_random_data(ec);
+
+		/*
+		 * Check for any kind of health error at this point including
+		 * intermittent or permanent errors. If we observed one,
+		 * re-initialize the entropy collector.
+		 */
+		if (jent_health_failure(ec)) {
+
+			/*
+			 * Re-allocate the entropy collector with updated
+			 * OSR, hash loop count and memory size.
+			 */
+			if (jent_health_failure_reset(
+				&ec, jent_entropy_collector_alloc_internal)) {
+				jent_entropy_collector_free(ec);
+				return NULL;
+			}
+
+			/*
+			 * The reset replaced ec with a freshly allocated
+			 * collector. That new collector has enable_notime
+			 * set but no running timer thread (the old thread
+			 * was stopped when the old collector was freed).
+			 * Restart the timer thread before re-entering the
+			 * loop, otherwise jent_get_nstime_internal will
+			 * spin forever waiting for a counter that nobody
+			 * increments.
+			 */
+			if (jent_notime_settick(ec)) {
+				jent_entropy_collector_free(ec);
+				return NULL;
+			}
+
+			/* Rerun startup sequence */
+			continue;
+		}
+	} while (ec->startup_state != jent_startup_completed);
+
+	jent_notime_unsettick(ec);
+
+	return ec;
+}
+
+JENT_PRIVATE_STATIC
+struct rand_data *jent_entropy_collector_alloc(unsigned int osr,
+					       unsigned int flags)
+{
+	struct rand_data *ec = _jent_entropy_collector_alloc(osr, flags);
+
+	if (!ec)
+		return ec;
+
+	/*
+	 * Define max_mem_set only if the external caller defined such memory.
+	 */
+	ec->max_mem_set = !!JENT_FLAGS_TO_MAX_MEMSIZE(flags);
+
+	return ec;
+}
+
+JENT_PRIVATE_STATIC
+void jent_entropy_collector_free(struct rand_data *entropy_collector)
+{
+	if (entropy_collector != NULL) {
+		/* Safety measure */
+		jent_notime_unsettick(entropy_collector);
+
+		jent_notime_disable(entropy_collector);
+
+		if (entropy_collector->hash_state != NULL) {
+			jent_sha3_dealloc(entropy_collector->hash_state);
+			entropy_collector->hash_state = NULL;
+		}
+
+		if (entropy_collector->mem != NULL) {
+			jent_zfree(entropy_collector->mem,
+				   jent_memsize(entropy_collector->flags));
+			entropy_collector->mem = NULL;
+		}
+		jent_zfree(entropy_collector, sizeof(struct rand_data));
+	}
+}
+
+int jent_time_entropy_init(unsigned int osr, unsigned int flags)
+{
+	struct rand_data *ec;
+	uint64_t *delta_history;
+	int i, time_backwards = 0, count_stuck = 0, ret = 0;
+	unsigned int health_test_result;
+
+	delta_history = jent_gcd_init(JENT_POWERUP_TESTLOOPCOUNT);
+	if (!delta_history)
+		return EMEM;
+
+	if (flags & JENT_FORCE_INTERNAL_TIMER)
+		jent_notime_force();
+	else
+		flags |= JENT_DISABLE_INTERNAL_TIMER;
+
+	/*
+	 * If the start-up health tests (including the APT and RCT) are not
+	 * run, then the entropy source is not 90B compliant. We could test if
+	 * fips_enabled should be set using the jent_fips_enabled() function,
+	 * but this can be overridden using the JENT_FORCE_FIPS flag, which
+	 * isn't passed in yet. It is better to run the tests on the small
+	 * amount of data that we have, which should not fail unless things
+	 * are really bad.
+	 */
+	flags |= JENT_FORCE_FIPS;
+	ec = jent_entropy_collector_alloc_internal(osr, flags);
+	if (!ec) {
+		ret = EMEM;
+		goto out;
+	}
+
+	if (jent_notime_settick(ec)) {
+		ret = EMEM;
+		goto out;
+	}
+
+	/* To initialize the prior time. */
+	jent_measure_jitter(ec, 0, NULL);
+
+	/* We could perform statistical tests here, but the problem is
+	 * that we only have a few loop counts to do testing. These
+	 * loop counts may show some slight skew leading to false positives.
+	 */
+
+	/*
+	 * We could add a check for system capabilities such as clock_getres or
+	 * check for CONFIG_X86_TSC, but it does not make much sense as the
+	 * following sanity checks verify that we have a high-resolution
+	 * timer.
+	 */
+#define CLEARCACHE 100
+	for (i = -CLEARCACHE; i < JENT_POWERUP_TESTLOOPCOUNT; i++) {
+		uint64_t start_time = 0, end_time = 0, delta = 0;
+		unsigned int stuck;
+
+		/* Invoke core entropy collection logic */
+		stuck = jent_measure_jitter(ec, 0, &delta);
+		end_time = ec->prev_time;
+		start_time = ec->prev_time - delta;
+
+		/* test whether timer works */
+		if (!start_time || !end_time) {
+			ret = ENOTIME;
+			goto out;
+		}
+
+		/*
+		 * test whether timer is fine grained enough to provide
+		 * delta even when called shortly after each other -- this
+		 * implies that we also have a high resolution timer
+		 */
+		if (!delta) {
+			ret = ECOARSETIME;
+			goto out;
+		}
+
+		/*
+		 * up to here we did not modify any variable that will be
+		 * evaluated later, but we already performed some work. Thus we
+		 * already have had an impact on the caches, branch prediction,
+		 * etc. with the goal to clear it to get the worst case
+		 * measurements.
+		 */
+		if (i < 0)
+			continue;
+
+		if (stuck)
+			count_stuck++;
+
+		/* test whether we have an increasing timer */
+		if (!(end_time > start_time))
+			time_backwards++;
+
+		/* Watch for common adjacent GCD values */
+		jent_gcd_add_value(delta_history, delta, i);
+	}
+
+	/*
+	 * we allow up to three times the time running backwards.
+	 * CLOCK_REALTIME is affected by adjtime and NTP operations. Thus,
+	 * if such an operation just happens to interfere with our test, it
+	 * should not fail. The value of 3 should cover the NTP case being
+	 * performed during our test run.
+	 */
+	if (time_backwards > 3) {
+		ret = ENOMONOTONIC;
+		goto out;
+	}
+
+	/* First, did we encounter a health test failure? */
+	if ((health_test_result = jent_health_failure(ec))) {
+		ret = (health_test_result & JENT_RCT_FAILURE) ? ERCT : EHEALTH;
+		goto out;
+	}
+
+	ret = jent_gcd_analyze(delta_history, JENT_POWERUP_TESTLOOPCOUNT,
+			       ec->osr);
+	if (ret)
+		goto out;
+
+	/*
+	 * If we have more than 90% stuck results, then this Jitter RNG is
+	 * likely to not work well.
+	 */
+	if (JENT_STUCK_INIT_THRES(JENT_POWERUP_TESTLOOPCOUNT) < count_stuck)
+		ret = ESTUCK;
+
+out:
+	jent_gcd_fini(delta_history, JENT_POWERUP_TESTLOOPCOUNT);
+
+	/* NOOP if notime disabled. Can be done unconditionally */
+	if (ec)
+		jent_notime_unsettick(ec);
+
+	jent_entropy_collector_free(ec);
+
+	return ret;
+}
+
+static inline int jent_entropy_init_common_pre(void)
+{
+	int ret;
+
+	jent_notime_block_switch();
+	jent_health_cb_block_switch();
+
+	if (jent_sha3_tester())
+		return EHASH;
+
+	ret = jent_gcd_selftest();
+
+	jent_selftest_run = 1;
+
+	return ret;
+}
+
+static inline int jent_entropy_init_common_post(int ret)
+{
+	/* Unmark the execution of the self tests if they failed. */
+	if (ret)
+		jent_selftest_run = 0;
+
+	return ret;
+}
+
+/*
+ * Note: This function and jent_entropy_init_ex() are NOT thread-safe.
+ * They modify global state (GCD, self-test flag, notime configuration).
+ * The caller must ensure that initialization is performed exactly once
+ * before any concurrent use of the library (e.g. via pthread_once or
+ * equivalent).
+ */
+JENT_PRIVATE_STATIC
+int jent_entropy_init(void)
+{
+	int ret = jent_entropy_init_common_pre();
+
+	if (ret)
+		return ret;
+
+	ret = jent_time_entropy_init(0, JENT_DISABLE_INTERNAL_TIMER);
+
+#ifdef JENT_CONF_ENABLE_INTERNAL_TIMER
+	if (ret)
+		ret = jent_time_entropy_init(0, JENT_FORCE_INTERNAL_TIMER);
+#endif /* JENT_CONF_ENABLE_INTERNAL_TIMER */
+
+	return jent_entropy_init_common_post(ret);
+}
+
+JENT_PRIVATE_STATIC
+int jent_entropy_init_ex(unsigned int osr, unsigned int flags)
+{
+	int ret = jent_entropy_init_common_pre();
+
+	if (ret)
+		return ret;
+
+	ret = ENOTIME;
+
+	/* Test without internal timer unless caller does not want it */
+	if (!(flags & JENT_FORCE_INTERNAL_TIMER))
+		ret = jent_time_entropy_init(osr,
+					flags | JENT_DISABLE_INTERNAL_TIMER);
+
+#ifdef JENT_CONF_ENABLE_INTERNAL_TIMER
+	/* Test with internal timer unless caller does not want it */
+	if (ret && !(flags & JENT_DISABLE_INTERNAL_TIMER))
+		ret = jent_time_entropy_init(osr,
+					     flags | JENT_FORCE_INTERNAL_TIMER);
+#endif /* JENT_CONF_ENABLE_INTERNAL_TIMER */
+
+	return jent_entropy_init_common_post(ret);
+}
+
+JENT_PRIVATE_STATIC
+int jent_entropy_switch_notime_impl(struct jent_notime_thread *new_thread)
+{
+	return jent_notime_switch(new_thread);
+}
+
+JENT_PRIVATE_STATIC
+int jent_set_fips_failure_callback(jent_fips_failure_cb cb)
+{
+	return jent_set_fips_failure_callback_internal(cb);
+}
diff --git a/src/jitterentropy-base.h b/src/jitterentropy-base.h
new file mode 100644
index 00000000000..436b6ec1c03
--- /dev/null
+++ b/src/jitterentropy-base.h
@@ -0,0 +1,38 @@
+/*
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef JITTERENTROPY_BASE_H
+#define JITTERENTROPY_BASE_H
+
+#include "jitterentropy.h"
+
+#ifdef __cplusplus
+extern "C"
+{
+#endif
+
+int jent_time_entropy_init(unsigned int osr, unsigned int flags);
+uint32_t jent_memsize(unsigned int flags);
+unsigned int jent_hashloop_cnt(unsigned int flags);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* JITTERENTROPY_BASE_H */
diff --git a/src/jitterentropy-gcd.c b/src/jitterentropy-gcd.c
new file mode 100644
index 00000000000..a99b69ff0c4
--- /dev/null
+++ b/src/jitterentropy-gcd.c
@@ -0,0 +1,186 @@
+/* Jitter RNG: GCD health test
+ *
+ * Copyright (C) 2021 - 2026, Joshua E. Hill <josh@keypair.us>
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include "jitterentropy-gcd.h"
+#include "jitterentropy-internal.h"
+
+/* The common divisor for all timestamp deltas */
+static uint64_t jent_common_timer_gcd = 0;
+
+static inline int jent_gcd_tested(void)
+{
+	return (jent_common_timer_gcd != 0);
+}
+
+/* A straight forward implementation of the Euclidean algorithm for GCD. */
+static inline uint64_t jent_gcd64(uint64_t a, uint64_t b)
+{
+	/* Make a greater a than or equal b. */
+	if (a < b) {
+		uint64_t c = a;
+
+		a = b;
+		b = c;
+	}
+
+	/* Now perform the standard inner-loop for this algorithm.*/
+	while (b != 0) {
+		uint64_t r;
+
+		r = a % b;
+
+		a = b;
+		b = r;
+	}
+
+	return a;
+}
+
+static int jent_gcd_analyze_internal(uint64_t *delta_history, size_t nelem,
+				     uint64_t *running_gcd_out,
+				     uint64_t *delta_sum_out)
+{
+	uint64_t running_gcd, delta_sum = 0;
+	size_t i;
+
+	if (!delta_history)
+		return -EAGAIN;
+
+	running_gcd = delta_history[0];
+
+	/* Now perform the analysis on the accumulated delta data. */
+	for (i = 1; i < nelem; i++) {
+		/*
+		 * ensure that we have a varying delta timer which is necessary
+		 * for the calculation of entropy -- perform this check
+		 * only after the first loop is executed as we need to prime
+		 * the old_data value
+		 */
+		if (delta_history[i] >= delta_history[i - 1])
+			delta_sum +=  delta_history[i] - delta_history[i - 1];
+		else
+			delta_sum +=  delta_history[i - 1] - delta_history[i];
+
+		/*
+		 * This calculates the gcd of all the delta values. that is
+		 * gcd(delta_1, delta_2, ..., delta_nelem)
+
+		 * Some timers increment by a fixed (non-1) amount each step.
+		 * This code checks for such increments, and allows the library
+		 * to output the number of such changes have occurred.
+		 */
+		running_gcd = jent_gcd64(delta_history[i], running_gcd);
+	}
+
+	*running_gcd_out = running_gcd;
+	*delta_sum_out = delta_sum;
+
+	return 0;
+}
+
+int jent_gcd_analyze(uint64_t *delta_history, size_t nelem, size_t osr)
+{
+	uint64_t running_gcd, delta_sum;
+	int ret = jent_gcd_analyze_internal(delta_history, nelem, &running_gcd,
+					    &delta_sum);
+
+	if (ret == -EAGAIN)
+		return 0;
+
+	/*
+	 * We assume 1/osr bits of entropy per sample. On average, variations
+	 * of deltas must be larger than 1 over osr cases; we do not capture
+	 * fractions. Hence delta_sum < (nelem / osr) means we cannot satisfy the
+	 * 1/osr bits of entropy per sample assumption.
+	 */
+	if ((delta_sum * osr) < nelem) {
+		ret = EMINVARVAR;
+		goto out;
+	}
+
+	/* Set a sensible maximum value. */
+	if (running_gcd >= UINT32_MAX / 2) {
+		ret = ECOARSETIME;
+		goto out;
+	}
+
+	/*  Adjust all deltas by the observed (small) common factor. */
+	if (!jent_gcd_tested())
+		jent_common_timer_gcd = running_gcd;
+
+out:
+	return ret;
+}
+
+uint64_t *jent_gcd_init(size_t nelem)
+{
+	uint64_t *delta_history;
+
+	delta_history = jent_zalloc(nelem * sizeof(uint64_t));
+	if (!delta_history)
+		return NULL;
+
+	return delta_history;
+}
+
+void jent_gcd_fini(uint64_t *delta_history, size_t nelem)
+{
+	if (delta_history)
+		jent_zfree(delta_history, nelem * sizeof(uint64_t));
+}
+
+int jent_gcd_get(uint64_t *value)
+{
+	if (!jent_gcd_tested())
+		return 1;
+
+	*value = jent_common_timer_gcd;
+	return 0;
+}
+
+int jent_gcd_selftest(void)
+{
+#define JENT_GCD_SELFTEST_ELEM 10
+#define JENT_GCD_SELFTEST_EXP 3ULL
+	uint64_t *gcd = jent_gcd_init(JENT_GCD_SELFTEST_ELEM);
+	uint64_t running_gcd, delta_sum;
+	unsigned int i;
+	int ret = EGCD;
+
+	if (!gcd)
+		return EMEM;
+
+	for (i = 0; i < JENT_GCD_SELFTEST_ELEM; i++)
+		jent_gcd_add_value(gcd, i * JENT_GCD_SELFTEST_EXP, i);
+
+	if (jent_gcd_analyze_internal(gcd, JENT_GCD_SELFTEST_ELEM,
+				      &running_gcd, &delta_sum))
+		goto out;
+
+	if (running_gcd != JENT_GCD_SELFTEST_EXP)
+		goto out;
+
+	ret = 0;
+
+out:
+	jent_gcd_fini(gcd, JENT_GCD_SELFTEST_ELEM);
+	return ret;
+}
diff --git a/src/jitterentropy-gcd.h b/src/jitterentropy-gcd.h
new file mode 100644
index 00000000000..de0f91e3489
--- /dev/null
+++ b/src/jitterentropy-gcd.h
@@ -0,0 +1,49 @@
+/*
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef JITTERENTROPY_GCD_H
+#define JITTERENTROPY_GCD_H
+
+#include "jitterentropy-internal.h"
+
+#ifdef __cplusplus
+extern "C"
+{
+#endif
+
+JENT_PRIVATE_STATIC
+int jent_gcd_analyze(uint64_t *delta_history, size_t nelem, size_t osr);
+JENT_PRIVATE_STATIC
+uint64_t *jent_gcd_init(size_t nelem);
+JENT_PRIVATE_STATIC
+void jent_gcd_fini(uint64_t *delta_history, size_t nelem);
+JENT_PRIVATE_STATIC
+int jent_gcd_get(uint64_t *value);
+JENT_PRIVATE_STATIC
+int jent_gcd_selftest(void);
+
+/* Watch for common adjacent GCD values */
+#define jent_gcd_add_value(delta_history, delta, idx)			\
+	delta_history[idx] = delta
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* JITTERENTROPY_GCD_H */
diff --git a/src/jitterentropy-health.c b/src/jitterentropy-health.c
new file mode 100644
index 00000000000..f0343c606f6
--- /dev/null
+++ b/src/jitterentropy-health.c
@@ -0,0 +1,766 @@
+/* Jitter RNG: Health Tests
+ *
+ * Copyright (C) 2021 - 2026, Joshua E. Hill <josh@keypair.us>
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include "jitterentropy-health.h"
+#include "jitterentropy-noise.h"
+
+static jent_fips_failure_cb fips_cb = NULL;
+static int jent_health_cb_switch_blocked = 0;
+
+void jent_health_cb_block_switch(void)
+{
+	jent_health_cb_switch_blocked = 1;
+}
+
+int jent_set_fips_failure_callback_internal(jent_fips_failure_cb cb)
+{
+	if (jent_health_cb_switch_blocked)
+		return -EAGAIN;
+	fips_cb = cb;
+	return 0;
+}
+
+/***************************************************************************
+ * Lag Predictor Test
+ *
+ * This test is a vendor-defined conditional test that is designed to detect
+ * a known failure mode where the result becomes mostly deterministic
+ * Note that (lag_observations & JENT_LAG_MASK) is the index where the next
+ * value provided will be stored.
+ ***************************************************************************/
+
+#ifdef JENT_HEALTH_LAG_PREDICTOR
+
+/*
+ * These cutoffs are configured using an entropy estimate of 1/osr under an
+ * alpha=2^(-22) for a window size of 131072. The other health tests use
+ * alpha=2^-30, but operate on much smaller window sizes. This larger selection
+ * of alpha makes the behavior per-lag-window similar to the APT test.
+ *
+ * The global cutoffs are calculated using the
+ * InverseBinomialCDF(n=(JENT_LAG_WINDOW_SIZE-JENT_LAG_HISTORY_SIZE), p=2^(-1/osr); 1-alpha)
+ * The local cutoffs are somewhat more complicated. For background, see Feller's
+ * _Introduction to Probability Theory and It's Applications_ Vol. 1,
+ * Chapter 13, section 7 (in particular see equation 7.11, where x is a root
+ * of the denominator of equation 7.6).
+ *
+ * We'll proceed using the notation of SP 800-90B Section 6.3.8 (which is
+ * developed in Kelsey-McKay-Turan paper "Predictive Models for Min-entropy
+ * Estimation".)
+ *
+ * Here, we set p=2^(-1/osr), seeking a run of successful guesses (r) with
+ * probability of less than (1-alpha). That is, it is very very likely
+ * (probability 1-alpha) that there is _no_ run of length r in a block of size
+ * JENT_LAG_WINDOW_SIZE-JENT_LAG_HISTORY_SIZE.
+ *
+ * We have to iteratively look for an appropriate value for the cutoff r.
+ */
+static const unsigned int jent_lag_global_cutoff_lookup[20] =
+	{ 66443,  93504, 104761, 110875, 114707, 117330, 119237, 120686, 121823,
+	 122739, 123493, 124124, 124660, 125120, 125520, 125871, 126181, 126457,
+	 126704, 126926 };
+static const unsigned int jent_lag_local_cutoff_lookup[20] =
+	{  38,  75, 111, 146, 181, 215, 250, 284, 318, 351,
+	  385, 419, 452, 485, 518, 551, 584, 617, 650, 683 };
+
+void jent_lag_init(struct rand_data *ec, unsigned int osr)
+{
+	/*
+	 * Establish the lag global and local cutoffs based on the presumed
+	 * entropy rate of 1/osr.
+	 */
+	/* TODO: add permanent health failure */
+	if (osr > ARRAY_SIZE(jent_lag_global_cutoff_lookup)) {
+		ec->lag_global_cutoff =
+			jent_lag_global_cutoff_lookup[
+				ARRAY_SIZE(jent_lag_global_cutoff_lookup) - 1];
+	} else {
+		ec->lag_global_cutoff = jent_lag_global_cutoff_lookup[osr - 1];
+	}
+
+	if (osr > ARRAY_SIZE(jent_lag_local_cutoff_lookup)) {
+		ec->lag_local_cutoff =
+			jent_lag_local_cutoff_lookup[
+				ARRAY_SIZE(jent_lag_local_cutoff_lookup) - 1];
+	} else {
+		ec->lag_local_cutoff = jent_lag_local_cutoff_lookup[osr - 1];
+	}
+}
+
+/**
+ * Reset the lag counters
+ *
+ * @param[in] ec Reference to entropy collector
+ */
+static void jent_lag_reset(struct rand_data *ec)
+{
+	unsigned int i;
+
+	/* Reset Lag counters */
+	ec->lag_prediction_success_count = 0;
+	ec->lag_prediction_success_run = 0;
+	ec->lag_best_predictor = 0; /* The first guess is basically arbitrary. */
+	ec->lag_observations = 0;
+
+	for (i = 0; i < JENT_LAG_HISTORY_SIZE; i++) {
+		ec->lag_scoreboard[i] = 0;
+		ec->lag_delta_history[i] = 0;
+	}
+}
+
+/*
+ * A macro for accessing the history. Index 0 is the last observed symbol
+ * index 1 is the symbol observed two inputs ago, etc.
+ */
+#define JENT_LAG_HISTORY(EC,LOC)					       \
+	((EC)->lag_delta_history[((EC)->lag_observations - (LOC) - 1) &	       \
+	 JENT_LAG_MASK])
+
+/**
+ * Insert a new entropy event into the lag predictor test
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] current_delta Current time delta
+ */
+static void jent_lag_insert(struct rand_data *ec, uint64_t current_delta)
+{
+	uint64_t prediction;
+	unsigned int i;
+
+	/* Initialize the delta_history */
+	if (ec->lag_observations < JENT_LAG_HISTORY_SIZE) {
+		ec->lag_delta_history[ec->lag_observations] = current_delta;
+		ec->lag_observations++;
+		return;
+	}
+
+	/*
+	 * The history is initialized. First make a guess and examine the
+	 * results.
+	 */
+	prediction = JENT_LAG_HISTORY(ec, ec->lag_best_predictor);
+
+	if (prediction == current_delta) {
+		/* The prediction was correct. */
+		ec->lag_prediction_success_count++;
+		ec->lag_prediction_success_run++;
+
+		/* TODO: add permanent health failure */
+		if ((ec->lag_prediction_success_run >= ec->lag_local_cutoff) ||
+		    (ec->lag_prediction_success_count >= ec->lag_global_cutoff))
+			ec->health_failure |= JENT_LAG_FAILURE;
+	} else {
+		/* The prediction wasn't correct. End any run of successes.*/
+		ec->lag_prediction_success_run = 0;
+	}
+
+	/* Now update the predictors using the current data. */
+	for (i = 0; i < JENT_LAG_HISTORY_SIZE; i++) {
+		if (JENT_LAG_HISTORY(ec, i) == current_delta) {
+			/*
+			 * The ith predictor (which guesses i + 1 symbols in
+			 * the past) successfully guessed.
+			 */
+			ec->lag_scoreboard[i] ++;
+
+			/*
+			 * Keep track of the best predictor (tie goes to the
+			 * shortest lag)
+			 */
+			if (ec->lag_scoreboard[i] >
+			    ec->lag_scoreboard[ec->lag_best_predictor])
+				ec->lag_best_predictor = i;
+		}
+	}
+
+	/*
+	 * Finally, update the lag_delta_history array with the newly input
+	 * value.
+	 */
+	ec->lag_delta_history[(ec->lag_observations) & JENT_LAG_MASK] =
+								current_delta;
+	ec->lag_observations++;
+
+	/*
+	 * lag_best_predictor now is the index of the predictor with the largest
+	 * number of correct guesses.
+	 * This establishes our next guess.
+	 */
+
+	/* Do we now need a new window? */
+	if (ec->lag_observations >= JENT_LAG_WINDOW_SIZE)
+		jent_lag_reset(ec);
+}
+
+static inline uint64_t jent_delta2(struct rand_data *ec, uint64_t current_delta)
+{
+	/* Note that delta2_n = delta_n - delta_{n-1} */
+	return jent_delta(JENT_LAG_HISTORY(ec, 0), current_delta);
+}
+
+static inline uint64_t jent_delta3(struct rand_data *ec, uint64_t delta2)
+{
+	/*
+	 * Note that delta3_n = delta2_n - delta2_{n-1}
+	 *		      = delta2_n - (delta_{n-1} - delta_{n-2})
+	 */
+	return jent_delta(jent_delta(JENT_LAG_HISTORY(ec, 1),
+				     JENT_LAG_HISTORY(ec, 0)), delta2);
+}
+
+void jent_lag_duplicate(struct rand_data *new_ec, struct rand_data *old_ec)
+{
+	unsigned int i;
+
+	new_ec->lag_prediction_success_run = old_ec->lag_prediction_success_run;
+	new_ec->lag_prediction_success_count =
+		old_ec->lag_prediction_success_count;
+	new_ec->lag_best_predictor = old_ec->lag_best_predictor;
+	new_ec->lag_observations = old_ec->lag_observations;
+
+	for (i = 0; i < JENT_LAG_HISTORY_SIZE; i++) {
+		new_ec->lag_scoreboard[i] = old_ec->lag_scoreboard[i];
+		new_ec->lag_delta_history[i] = old_ec->lag_delta_history[i];
+	}
+}
+
+#else /* JENT_HEALTH_LAG_PREDICTOR */
+
+static inline void jent_lag_insert(struct rand_data *ec, uint64_t current_delta)
+{
+	(void)ec;
+	(void)current_delta;
+}
+
+static inline uint64_t jent_delta2(struct rand_data *ec, uint64_t current_delta)
+{
+	uint64_t delta2 = jent_delta(ec->last_delta, current_delta);
+
+	ec->last_delta = current_delta;
+	return delta2;
+}
+
+static inline uint64_t jent_delta3(struct rand_data *ec, uint64_t delta2)
+{
+	uint64_t delta3 = jent_delta(ec->last_delta2, delta2);
+
+	ec->last_delta2 = delta2;
+	return delta3;
+}
+
+static inline void jent_lag_init(struct rand_data *ec, unsigned int osr)
+{
+	(void)ec;
+	(void)osr;
+}
+
+void jent_lag_duplicate(struct rand_data *new_ec, struct rand_data *old_ec)
+{
+	new_ec->last_delta = old_ec->last_delta;
+	new_ec->last_delta2 = old_ec->last_delta2;
+}
+
+#endif /* JENT_HEALTH_LAG_PREDICTOR */
+
+/***************************************************************************
+ * Adaptive Proportion Test
+ *
+ * This test complies with SP800-90B section 4.4.2.
+ ***************************************************************************/
+
+/*
+ * See the SP 800-90B comment #10b for the corrected cutoff for the SP 800-90B
+ * APT.
+ * http://www.untruth.org/~josh/sp80090b/UL%20SP800-90B-final%20comments%20v1.9%2020191212.pdf
+ * In in the syntax of R, this is C = 2 + qbinom(1 - 2^(-30), 511, 2^(-1/osr)).
+ * (The original formula wasn't correct because the first symbol must
+ * necessarily have been observed, so there is no chance of observing 0 of these
+ * symbols.)
+ *
+ * For the alpha < 2^-53, R cannot be used as it uses a float data type without
+ * arbitrary precision. A SageMath script is used to calculate those cutoff
+ * values.
+ *
+ * For any value above 14, this yields the maximal allowable value of 512
+ * (by FIPS 140-2 IG 7.19 Resolution # 16, we cannot choose a cutoff value that
+ * renders the test unable to fail).
+ */
+static const unsigned int jent_apt_cutoff_lookup[15]=
+	{ 325, 422, 459, 477, 488, 494, 499, 502,
+	  505, 507, 508, 509, 510, 511, 512 };
+static const unsigned int jent_apt_cutoff_permanent_lookup[15]=
+	{ 355, 447, 479, 494, 502, 507, 510, 512,
+	  512, 512, 512, 512, 512, 512, 512 };
+
+static void jent_apt_init(struct rand_data *ec)
+{
+	/*
+	 * Establish the apt_cutoff based on the presumed entropy rate of
+	 * 1/osr.
+	 */
+	if (ec->osr >= ARRAY_SIZE(jent_apt_cutoff_lookup)) {
+		ec->apt_cutoff = jent_apt_cutoff_lookup[
+			ARRAY_SIZE(jent_apt_cutoff_lookup) - 1];
+		ec->apt_cutoff_permanent = jent_apt_cutoff_permanent_lookup[
+			ARRAY_SIZE(jent_apt_cutoff_permanent_lookup) - 1];
+	} else {
+		ec->apt_cutoff = jent_apt_cutoff_lookup[ec->osr - 1];
+		ec->apt_cutoff_permanent =
+				jent_apt_cutoff_permanent_lookup[ec->osr - 1];
+	}
+}
+
+/*
+ * For NTG.1: 8-fold security margin
+ * alpha for intermdiate error: 2^-30
+ * alpha for permanent error: 2^-60
+ *
+ * Example formula for R for intermediate cutoffs:
+ * C = 2 + qbinom(1 - 2^(-30), 511, 2^(-8/osr))
+ */
+static const unsigned int jent_apt_cutoff_lookup_ntg1[15]=
+	{ 17, 71, 136, 191, 236, 272, 301, 325,
+	  345, 361, 375, 388, 398, 407, 415 };
+static const unsigned int jent_apt_cutoff_permanent_lookup_ntg1[15]=
+	{ 26, 92, 162, 221, 267, 303, 332, 355,
+	  375, 390, 404, 415, 425, 433, 440 };
+
+static void jent_apt_init_ntg1(struct rand_data *ec)
+{
+	if (ec->osr >= ARRAY_SIZE(jent_apt_cutoff_lookup_ntg1)) {
+		ec->apt_cutoff = jent_apt_cutoff_lookup_ntg1[
+			ARRAY_SIZE(jent_apt_cutoff_lookup_ntg1) - 1];
+		ec->apt_cutoff_permanent =
+			jent_apt_cutoff_permanent_lookup_ntg1[
+			ARRAY_SIZE(jent_apt_cutoff_permanent_lookup_ntg1) - 1];
+	} else {
+		ec->apt_cutoff = jent_apt_cutoff_lookup_ntg1[ec->osr - 1];
+		ec->apt_cutoff_permanent =
+			jent_apt_cutoff_permanent_lookup_ntg1[ec->osr - 1];
+	}
+}
+
+static void jent_apt_reinit(struct rand_data *ec,
+			    uint64_t current_delta,
+			    unsigned int apt_count,
+			    unsigned int apt_observations)
+{
+	ec->apt_base = current_delta;	/* APT Step 1 */
+	ec->apt_base_set = 1;		/* APT Step 2 */
+
+	/*
+	 * Reset APT counter
+	 * Note that we've taken in the first symbol in the window.
+	 *
+	 * Thus, if apt_count is zero, set it to the intermittent error.
+	 */
+	if (apt_count)
+		ec->apt_count = apt_count;
+	else
+		ec->apt_count = ec->apt_cutoff;
+	ec->apt_observations = apt_observations;
+}
+
+void jent_apt_duplicate(struct rand_data *new_ec, struct rand_data *old_ec)
+{
+	if (old_ec->apt_observations) {
+		/* APT re-initialization to intermittent error */
+		jent_apt_reinit(new_ec, old_ec->apt_base, 0,
+				old_ec->apt_observations);
+	}
+}
+
+/**
+ * Reset the APT counter
+ *
+ * @param[in] ec Reference to entropy collector
+ */
+static void jent_apt_reset(struct rand_data *ec)
+{
+	/* When reset, accept the _next_ value input as the new base. */
+	ec->apt_base_set = 0;
+}
+
+/**
+ * Insert a new entropy event into APT
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] current_delta  Current time delta
+ */
+static void jent_apt_insert(struct rand_data *ec, uint64_t current_delta)
+{
+	current_delta &= JENT_APT_MASK;
+
+	/* Initialize the base reference */
+	if (!ec->apt_base_set) {
+		jent_apt_reinit(ec, current_delta, 1, 1);
+		return;
+	}
+
+	if (current_delta == ec->apt_base) {
+		ec->apt_count++;		/* B = B + 1 */
+
+		/* Note, ec->apt_count starts with one. */
+		if (ec->apt_count >= ec->apt_cutoff_permanent)
+			ec->health_failure |= JENT_APT_FAILURE_PERMANENT;
+		else if (ec->apt_count == ec->apt_cutoff)
+			ec->health_failure |= JENT_APT_FAILURE;
+	}
+
+	ec->apt_observations++;
+
+	/* Completed one window, the next symbol input will be new apt_base. */
+	if (ec->apt_observations >= JENT_APT_WINDOW_SIZE)
+		jent_apt_reset(ec);		/* APT Step 4 */
+}
+
+/***************************************************************************
+ * Stuck Test and its use as Repetition Count with Memory Test
+ *
+ * The Jitter RNG applies the stuck test to the repetition count test with
+ * memory as defined in a paper "Überlegungen zum Jitter-RNG" by Jonas Fiege,
+ * Johannes Mittmann, Werner Schindler, 6. Februar 2026. This document
+ * outlines a health test which applies the standard normal distribution. Using
+ * the distribution, the cutoffs are calculated by applying the heuristic
+ * entropy value (potentially adjusted by a safety factor).
+ *
+ * The test is defined to cover the window required non-rejected time deltas
+ * to be generated for one output block of 256 bits of data. This window
+ * is 321 * OSR as implemented by jent_random_data_one.
+ *
+ * The intermittent cutoff is defined by calculating
+ * round(pnorm(2^(-(safety_factor)/OSR))*321*OSR)
+ * where safety_factor is 1 for common case, 8 for the NTG.1.
+ *
+ * The permanent cutoff is defined by calculating
+ * round(pnorm(2^(-(safety_factor / 2)/OSR))*321*OSR)
+ ***************************************************************************/
+
+/*
+ * Recovery loop count defining the number of successful generation of
+ * random blocks after a RCT with mem health alarm to recover from that
+ * alarm.
+ */
+#define JENT_RCT_MEM_RECOVERY_LOOP_CNT 10
+
+/*
+ * RCT with memory using tau = 3 - these values effectively disables the
+ * health test.
+ */
+static const unsigned short jent_rct_mem_cutoff_lookup[] =
+	{ 107,  214,  321,  428,  535,  642,  749,  856,  963, 1070,
+	  1177, 1284, 1391, 1498, 1605, 1712, 1819, 1926, 2033, 2140 };
+/* RCT with memory using tau = 3 */
+static const unsigned short jent_rct_mem_cutoff_permanent_lookup[] =
+	{ 108,  215,  322,  429,  536,  643,  750,  857,  964, 1071,
+	  1178, 1285, 1392, 1499, 1606, 1713, 1820, 1927, 2034, 2141 };
+
+static void jent_rct_mem_init(struct rand_data *ec)
+{
+	if (ec->osr >= ARRAY_SIZE(jent_rct_mem_cutoff_lookup)) {
+		ec->rct_mem_cutoff = jent_rct_mem_cutoff_lookup[
+			ARRAY_SIZE(jent_rct_mem_cutoff_lookup) - 1];
+		ec->rct_mem_cutoff_permanent =
+			jent_rct_mem_cutoff_permanent_lookup[
+			ARRAY_SIZE(jent_rct_mem_cutoff_permanent_lookup) - 1];
+	} else {
+		ec->rct_mem_cutoff = jent_rct_mem_cutoff_lookup[ec->osr - 1];
+		ec->rct_mem_cutoff_permanent =
+			jent_rct_mem_cutoff_permanent_lookup[ec->osr - 1];
+	}
+}
+
+/*
+ * For NTG.1: 8-fold security margin using tau 4 with a significance level
+ * pnorm(-4) yielding 3.17e-05 (roughly 2^-15) for first-order errors. Due to
+ * the recovery loop we can afford such higher value.
+ */
+static const unsigned short jent_rct_mem_cutoff_lookup_ntg1[] =
+	{ 4,    46,   134,  255,  399,  560,  733,  856,  963,  1070,
+	  1177, 1284, 1391, 1498, 1605, 1712, 1819, 1926, 2033, 2140 };
+/*
+ * For NTG.1: 8-fold security margin using tau 5 with a significance level of
+ * pnorm(-5) yielding about 2^-20.
+ */
+static const unsigned short jent_rct_mem_cutoff_permanent_lookup_ntg1[] =
+	{ 5,    50,   142,  265,  410,  572,  746,  857,  964,  1071,
+	  1178, 1285, 1392, 1499, 1606, 1713, 1820, 1927, 2034, 2141 };
+static void jent_rct_mem_init_ntg1(struct rand_data *ec)
+{
+	if (ec->osr >= ARRAY_SIZE(jent_rct_mem_cutoff_lookup_ntg1)) {
+		ec->rct_mem_cutoff = jent_rct_mem_cutoff_lookup_ntg1[
+			ARRAY_SIZE(jent_rct_mem_cutoff_lookup_ntg1) - 1];
+		ec->rct_mem_cutoff_permanent =
+			jent_rct_mem_cutoff_permanent_lookup_ntg1[
+			ARRAY_SIZE(jent_rct_mem_cutoff_permanent_lookup_ntg1) - 1];
+	} else {
+		ec->rct_mem_cutoff =
+			jent_rct_mem_cutoff_lookup_ntg1[ec->osr - 1];
+		ec->rct_mem_cutoff_permanent =
+			jent_rct_mem_cutoff_permanent_lookup_ntg1[ec->osr - 1];
+	}
+}
+
+static void jent_rct_mem_insert(struct rand_data *ec, unsigned int stuck)
+{
+	/* Start of a new window */
+	if (ec->rct_mem_ctr == 0)
+		ec->rct_mem_count = 0;
+
+	/*
+	 * If we are outside of a window, do not bother any more: the health
+	 * test will not be applied any more.
+	 *
+	 * We could simply return at this point if we leave the window, but then
+	 * we have a multi-modal behavior of the noise source, because if the
+	 * window is completed, a significant part of the code is not executed.
+	 * Therefore we apply a different strategy: always apply the health
+	 * test, but only set a health error if we are within the window.
+	 */
+#define JENT_RCT_MEM_IN_WINDOW	(ec->rct_mem_ctr < ec->rct_mem_nosr)
+
+	/*
+	 * According to the specification of this health test, we only consider
+	 * every third iteration count.
+	 *
+	 * Again, we could simply return here, but that would again imply a
+	 * multi-modal behavior. Therefore, always perform the health test
+	 * and turn it into a noop.
+	 */
+#define JENT_RCT_MEM_SKIP_STUCK (ec->rct_mem_ctr % 3)
+
+	/*
+	 * We have a stuck value, count it
+	 */
+	if (stuck && JENT_RCT_MEM_IN_WINDOW && !JENT_RCT_MEM_SKIP_STUCK)
+		ec->rct_mem_count++;
+
+	/*
+	 * Apply the cut off value.
+	 */
+	if (ec->rct_mem_count >= ec->rct_mem_cutoff_permanent) {
+		if (JENT_RCT_MEM_IN_WINDOW)
+			ec->health_failure |= JENT_RCT_MEM_FAILURE_PERMANENT;
+	} else if (ec->rct_mem_count == ec->rct_mem_cutoff) {
+		/*
+		 * This is a "recovery loop" to recover from expected false
+		 * positives of the health test. Note, the health test cutoffs
+		 * have a significantly higher false positive rate than the
+		 * APT and RCT. Therefore, this loop generates additional
+		 * random values to see whether no health test is detected
+		 * during this loop. If no health test error is seen, then
+		 * we incurred an expected spurious false positive that we
+		 * can ignore. The random data generated by that recovery
+		 * loop is simply added to the internal state and thus is not
+		 * wasted.
+		 */
+		if (!ec->in_recovery) {
+			unsigned int i;
+
+			/*
+			 * Clear the RCT with mem counter to generate fresh
+			 * data.
+			 */
+			ec->rct_mem_count = 0;
+			ec->in_recovery = 1;
+			for (i = 0; i < JENT_RCT_MEM_RECOVERY_LOOP_CNT; i++)
+				jent_random_data(ec);
+			ec->in_recovery = 0;
+
+			/*
+			 * We now leave the set health falures incurred from
+			 * the jent_random_data loop. If that loop did not
+			 * detect a failure, we have no failure at this point
+			 * either. Also, leave the rct_mem_count value as is.
+			 */
+		} else {
+			if (JENT_RCT_MEM_IN_WINDOW)
+				ec->health_failure |= JENT_RCT_MEM_FAILURE;
+		}
+	}
+
+	/*
+	 * Count up the seen measurements if we are in the window - this
+	 * prevents also a wrap-around.
+	 */
+	if (JENT_RCT_MEM_IN_WINDOW)
+		ec->rct_mem_ctr++;
+}
+
+void jent_rct_mem_duplicate(struct rand_data *new_ec, struct rand_data *old_ec)
+{
+	new_ec->rct_mem_count = old_ec->rct_mem_cutoff;
+}
+
+/***************************************************************************
+ * Stuck Test and its use as Repetition Count Test
+ *
+ * The Jitter RNG uses an enhanced version of the Repetition Count Test
+ * (RCT) specified in SP800-90B section 4.4.1. Instead of counting identical
+ * back-to-back values, the input to the RCT is the counting of the stuck
+ * values during the generation of one Jitter RNG output block.
+ *
+ * The RCT is applied with an alpha of 2^{-30} compliant to SP800-90B section
+ * 4.2 for the intermittent failure and 2^{-60} for permanent failures.
+ *
+ * During the counting operation, the Jitter RNG always calculates the RCT
+ * cut-off value of C. If that value exceeds the allowed cut-off value,
+ * the Jitter RNG output block will be calculated completely but discarded at
+ * the end. The caller of the Jitter RNG is informed with an error code.
+ ***************************************************************************/
+static void jent_rct_init(struct rand_data *ec, unsigned short safety)
+{
+	unsigned short osr = (unsigned short)ec->osr;
+
+	ec->rct_cutoff = JENT_HEALTH_RCT_INTERMITTENT_CUTOFF(osr);
+	ec->rct_cutoff_permanent = JENT_HEALTH_RCT_PERMANENT_CUTOFF(osr);
+
+	if (safety) {
+		ec->rct_cutoff = (unsigned short)
+			((ec->rct_cutoff + safety - 1) / safety);
+		ec->rct_cutoff_permanent = (unsigned short)
+			((ec->rct_cutoff_permanent + safety - 1) / safety);
+	}
+}
+
+void jent_rct_duplicate(struct rand_data *new_ec)
+{
+	/*
+	 * RCT re-initialization to intermittent error: As during a reset,
+	 * the OSR is updated and the OSR is at the same time the cutoff for
+	 * the RCT, we re-initialize the new RCT to the intermittent error
+	 * value based on the new OSR.
+	 */
+	new_ec->rct_count =
+		(unsigned int)(JENT_HEALTH_RCT_INTERMITTENT_CUTOFF(new_ec->osr));
+}
+
+/**
+ * Repetition Count Test as defined in SP800-90B section 4.4.1
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] stuck Indicator whether the value is stuck
+ */
+static void jent_rct_insert(struct rand_data *ec, unsigned int stuck)
+{
+	if (stuck) {
+		ec->rct_count++;
+
+		if (ec->rct_count >= ec->rct_cutoff_permanent) {
+			ec->health_failure |= JENT_RCT_FAILURE_PERMANENT;
+		} else if (ec->rct_count == ec->rct_cutoff) {
+			ec->health_failure |= JENT_RCT_FAILURE;
+		}
+	} else {
+		/* Must start at zero to reach the correct cutoff value */
+		ec->rct_count = 0;
+	}
+}
+
+/**
+ * Stuck test by checking the:
+ * 	1st derivative of the jitter measurement (time delta)
+ * 	2nd derivative of the jitter measurement (delta of time deltas)
+ * 	3rd derivative of the jitter measurement (delta of delta of time deltas)
+ *
+ * All values must always be non-zero.
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] current_delta  Jitter time delta
+ *
+ * @return
+ * 	0 jitter measurement not stuck (good bit)
+ * 	1 jitter measurement stuck (reject bit)
+ */
+unsigned int jent_stuck(struct rand_data *ec, uint64_t current_delta)
+{
+	uint64_t delta2 = jent_delta2(ec, current_delta);
+	uint64_t delta3 = jent_delta3(ec, delta2);
+	unsigned int stuck = !current_delta || !delta2 || !delta3;
+
+	/*
+	 * Insert the result of the comparison of two back-to-back time
+	 * deltas.
+	 */
+	jent_apt_insert(ec, current_delta);
+	jent_lag_insert(ec, current_delta);
+
+	/* RCT with stuck result */
+	jent_rct_insert(ec, stuck);
+	jent_rct_mem_insert(ec, stuck);
+
+	return stuck;
+}
+
+/**
+ * Report any health test failures
+ *
+ * @param[in] ec Reference to entropy collector
+ *
+ * @return a bitmask indicating which tests failed
+ *	0 No health test failure
+ *	1 RCT failure
+ *	2 APT failure
+ *	4 Lag predictor test failure
+ *	8 RCT with memory failure
+ *	1<<JENT_PERMANENT_FAILURE_SHIFT RCT permanent failure
+ *	2<<JENT_PERMANENT_FAILURE_SHIFT APT permanent failure
+ *	4<<JENT_PERMANENT_FAILURE_SHIFT Lag predictor test permanent failure
+ *	8<<JENT_PERMANENT_FAILURE_SHIFT RCT with memory permanent failure
+ */
+unsigned int jent_health_failure(struct rand_data *ec)
+{
+	/* Test is only enabled in FIPS mode */
+	if (!ec->fips_enabled)
+		return 0;
+
+	if (fips_cb && ec->health_failure) {
+		fips_cb(ec, ec->health_failure);
+	}
+
+	return ec->health_failure;
+}
+
+/**
+ * Initialize the health tests
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] inittype Startup type
+ */
+void jent_health_init(struct rand_data *ec, enum jent_health_init_type inittype)
+{
+	/* Must start at zero to reach the correct cutoff value */
+	ec->rct_count = 0;
+	jent_lag_init(ec, ec->osr);
+	switch (inittype) {
+	case jent_health_init_type_ntg1:
+		jent_apt_init_ntg1(ec);
+		jent_rct_init(ec, 8);
+		jent_rct_mem_init_ntg1(ec);
+		break;
+	case jent_health_init_type_common:
+	default:
+		jent_apt_init(ec);
+		jent_rct_init(ec, 0);
+		jent_rct_mem_init(ec);
+		break;
+	}
+}
diff --git a/src/jitterentropy-health.h b/src/jitterentropy-health.h
new file mode 100644
index 00000000000..d28ea7da2c7
--- /dev/null
+++ b/src/jitterentropy-health.h
@@ -0,0 +1,92 @@
+/*
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef JITTERENTROPY_HEALTH_H
+#define JITTERENTROPY_HEALTH_H
+
+#include "jitterentropy-internal.h"
+
+#ifdef __cplusplus
+extern "C"
+{
+#endif
+
+void jent_health_cb_block_switch(void);
+int jent_set_fips_failure_callback_internal(jent_fips_failure_cb cb);
+
+static inline uint64_t jent_delta(uint64_t prev, uint64_t next)
+{
+	/*
+	 * Return the delta between two values. If the values are monotonic
+	 * increasing counters which can wrap, this caluculation implicitly
+	 * returns the absolute value of the delta all the time.
+	 */
+	return (next - prev);
+}
+
+#if 0
+static inline uint64_t jent_delta_abs(uint64_t prev, uint64_t next)
+{
+	/*
+	 * Return the absolute value of the delta when the values are not a
+	 * monotonic counter that may wrap.
+	 */
+	return (next > prev) ? (next - prev) : (prev - next);
+}
+#endif
+
+
+/*
+* The cutoff value is based on the following consideration:
+* alpha = 2^-30 or 2^-60 as recommended in SP800-90B.
+* In addition, we require an entropy value H of 1/osr as this is the minimum
+* entropy required to provide full entropy. Note, we collect
+* (DATA_SIZE_BITS + ENTROPY_SAFETY_FACTOR)*osr deltas for inserting them into
+* the entropy pool which should then have (close to) DATA_SIZE_BITS bits of
+* entropy in the conditioned output.
+*
+* Note, ec->rct_count (which equals to value B in the pseudo code of SP800-90B
+* section 4.4.1) starts with zero (see jent_health_init(), jent_rct_insert()).
+* Hence we need to subtract one from the cutoff value as calculated following
+* SP800-90B. Thus C = ceil(-log_2(alpha)/H) = 30*osr or 60*osr.
+*/
+/* RCT: Intermittent cutoff threshold for alpha = 2**-30 */
+#define JENT_HEALTH_RCT_INTERMITTENT_CUTOFF(x) ((x) * 30)
+/* RCT: permanent cutoff threshold for alpha = 2**-60 */
+#define JENT_HEALTH_RCT_PERMANENT_CUTOFF(x) ((x) * 60)
+
+void jent_lag_duplicate(struct rand_data *new_ec, struct rand_data *old_ec);
+void jent_apt_duplicate(struct rand_data *new_ec, struct rand_data *old_ec);
+void jent_rct_duplicate(struct rand_data *new_ec);
+void jent_rct_mem_duplicate(struct rand_data *new_ec, struct rand_data *old_ec);
+unsigned int jent_stuck(struct rand_data *ec, uint64_t current_delta);
+unsigned int jent_health_failure(struct rand_data *ec);
+
+enum jent_health_init_type {
+	jent_health_init_type_common,
+	jent_health_init_type_ntg1,
+};
+void jent_health_init(struct rand_data *ec,
+		      enum jent_health_init_type inittype);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* JITTERENTROPY_HEALTH_H */
diff --git a/src/jitterentropy-internal.h b/src/jitterentropy-internal.h
new file mode 100644
index 00000000000..69884c7220c
--- /dev/null
+++ b/src/jitterentropy-internal.h
@@ -0,0 +1,419 @@
+/*
+ * Non-physical true random number generator based on timing jitter.
+ *
+ * Copyright Stephan Mueller <smueller@chronox.de>, 2014 - 2026
+ *
+ * License
+ * =======
+ *
+ * Redistribution and use in source and binary forms, with or without
+ * modification, are permitted provided that the following conditions
+ * are met:
+ * 1. Redistributions of source code must retain the above copyright
+ *    notice, and the entire permission notice in its entirety,
+ *    including the disclaimer of warranties.
+ * 2. Redistributions in binary form must reproduce the above copyright
+ *    notice, this list of conditions and the following disclaimer in the
+ *    documentation and/or other materials provided with the distribution.
+ * 3. The name of the author may not be used to endorse or promote
+ *    products derived from this software without specific prior
+ *    written permission.
+ *
+ * ALTERNATIVELY, this product may be distributed under the terms of
+ * the GNU General Public License, in which case the provisions of the GPL are
+ * required INSTEAD OF the above restrictions.  (This clause is
+ * necessary due to a potential bad interaction between the GPL and
+ * the restrictions contained in a BSD-style copyright.)
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef _JITTERENTROPY_INTERNAL_H
+#define _JITTERENTROPY_INTERNAL_H
+
+#include "jitterentropy.h"
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#define BUILD_BUG_ON(condition) ((void)sizeof(char[1 - 2*!!(condition)]))
+
+#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
+
+#ifndef JENT_STUCK_INIT_THRES
+/*
+ * Per default, not more than 90% of all measurements during initialization
+ * are allowed to be stuck.
+ *
+ * It is allowed to change this value as required for the intended environment.
+ */
+#define JENT_STUCK_INIT_THRES(x) (((x) * 9) / 10)
+#endif
+
+/***************************************************************************
+ * Jitter RNG Configuration Section
+ *
+ * You may alter the following options
+ ***************************************************************************/
+
+/*
+ * Enable timer-less timer support with JENT_CONF_ENABLE_INTERNAL_TIMER
+ *
+ * In case the hardware is identified to not provide a high-resolution time
+ * stamp, this option enables a built-in high-resolution time stamp mechanism.
+ *
+ * The timer-less noise source is based on threads. This noise source requires
+ * the linking with the POSIX threads library. I.e. the executing environment
+ * must offer POSIX threads. If this option is disabled, no linking
+ * with the POSIX threads library is needed.
+ */
+
+/*
+ * Shall the LAG predictor health test be enabled?
+ */
+#define JENT_HEALTH_LAG_PREDICTOR
+
+/*
+ * Shall the jent_memaccess use a (statistically) random selection for the
+ * memory to update?
+ */
+#ifndef JENT_TEST_MEASURE_RAW_MEMORY_ACCESS
+#define JENT_RANDOM_MEMACCESS
+#else
+#undef JENT_RANDOM_MEMACCESS
+#endif
+
+/*
+ * Mask specifying the number of bits of the raw entropy data of the time delta
+ * value used for the APT.
+ *
+ * This value implies that for the APT, only the bits specified by
+ * JENT_APT_MASK are taken. This was suggested in a draft IG D.K resolution 22
+ * provided by NIST, but further analysis
+ * (https://www.untruth.org/~josh/sp80090b/CMUF%20EWG%20Draft%20IG%20D.K%20Comments%20D10.pdf)
+ * suggests that this truncation / translation generally results in a health
+ * test with both a higher false positive rate (because multiple raw symbols
+ * map to the same symbol within the health test) and a lower statistical power
+ * when the APT cutoff is selected based on the apparent truncated entropy
+ * (i.e., truncation generally makes the test worse). NIST has since withdrawn
+ * this draft and stated that they will not propose truncation prior to
+ * health testing.
+ * Because the general tendency of such truncation to make the health test
+ * worse the default value is set such that no data is masked out and this
+ * should only be changed if a hardware-specific analysis suggests that some
+ * other mask setting is beneficial.
+ * The mask is applied to a time stamp where the GCD is already divided out, and thus no
+ * "non-moving" low-order bits are present.
+ */
+#define JENT_APT_MASK		(UINT64_C(0xffffffffffffffff))
+
+/*
+ * This parameter defines the default memory buffer size for the memory access
+ * loop. This value implies a memory size of 1 << JENT_DEFAULT_MEMORY_BITS.
+ *
+ * It is permissible to configure this value differently at compile time if the
+ * observed entropy rate is too small.
+ *
+ * This parameter is applied if the Jitter RNG:
+ * - is not instantiated with JENT_MAX_MEMSIZE_* flag
+ * - cannot determine the L1 cache size during starup.
+ */
+#ifndef JENT_DEFAULT_MEMORY_BITS
+# define JENT_DEFAULT_MEMORY_BITS 18
+#endif
+
+/* This parameter establishes the multiplicative factor that the desired
+ * memory region size should be larger than the observed cache size; the
+ * multiplicative factor is 2^JENT_CACHE_SHIFT_BITS.
+ * Set this to 0 if the desired memory region should be at least as large as
+ * the cache. If one wants most of the memory updates to result in a memory
+ * update, then this value should be at least 1.
+ * If the memory updates should dominantly result in a memory update, then
+ * the value should be set to at least 3.
+ * The actual size of the memory region is never larger than requested by
+ * the passed in JENT_MAX_MEMSIZE_* flag (if provided) or JENT_MEMORY_SIZE
+ * (if no JENT_MAX_MEMSIZE_* flag is provided).
+ */
+#ifndef JENT_CACHE_SHIFT_BITS
+#define JENT_CACHE_SHIFT_BITS 0
+#endif
+
+/*
+ * Memory access loop count: This value defines the default memory access loop
+ * count. The memory access loop is one of the hearts of the Jitter RNG. The
+ * number of loop counts has a direct impact on the entropy rate.
+ *
+ * It is permissible to configure this value differently at compile time if the
+ * observed entropy rate is too small.
+ *
+ * NOTE: When you modify this value, you are directly altering the behavior of
+ * the noise source. Make sure you fully understand what you do. If you want to
+ * individually measure the memory access loop entropy rate, use the
+ * jitterentropy-hashtime tool with the command line option of --memaccess.
+ */
+#ifndef JENT_MEM_ACC_LOOP_DEFAULT
+#define JENT_MEM_ACC_LOOP_DEFAULT 128
+#endif
+
+/*
+ * Memory access loop initialization count: This value defines the multiplier of
+ * the memory access loop count during initialization phase, when the memory
+ * access based loop is the sole entropy provider. Typically a higher iteration
+ * count is necessary to take enough time.
+ *
+ * It is permissible to configure this value differently at compile time if the
+ * observed entropy rate is too small.
+ *
+ * NOTE: When you modify this value, you are directly altering the behavior of
+ * the noise source during NTG.1 initialization.
+ * Make sure you fully understand what you do. If you want to
+ * individually measure the hash loop entropy rate, use the
+ * jitterentropy-hashtime tool with the command line option of --hashloop.
+ */
+#ifndef JENT_MEM_ACC_LOOP_INIT
+#define JENT_MEM_ACC_LOOP_INIT 3
+#endif
+
+/*
+ * Hash loop count: This value defines the default hash loop count. The hash
+ * loop is one of the hearts of the Jitter RNG. The number of loop counts has a
+ * direct impact on the entropy rate.
+ *
+ * It is permissible to configure this value differently at compile time if the
+ * observed entropy rate is too small.
+ *
+ * This value is applied if the Jitter RNG:
+ * - is not instantiated with JENT_HASHLOOP_* flag
+ *
+ * NOTE: When you modify this value, you are directly altering the behavior of
+ * the noise source. Make sure you fully understand what you do. If you want to
+ * individually measure the hash loop entropy rate, use the
+ * jitterentropy-hashtime tool with the command line option of --hashloop.
+ */
+#ifndef JENT_HASH_LOOP_DEFAULT
+#define JENT_HASH_LOOP_DEFAULT 1
+#endif
+
+/*
+ * Hash loop initialization count: This value defines the multiplier of the
+ * hash loop count during initialization phase, when the SHA-3-based loop is the
+ * sole entropy provider. Typically a higher iteration count is necessary to
+ * take enough time.
+ *
+ * It is permissible to configure this value differently at compile time if the
+ * observed entropy rate is too small.
+ *
+ * NOTE: When you modify this value, you are directly altering the behavior of
+ * the noise source during NTG.1 initialization.
+ * Make sure you fully understand what you do. If you want to
+ * individually measure the hash loop entropy rate, use the
+ * jitterentropy-hashtime tool with the command line option of --hashloop.
+ */
+#ifndef JENT_HASH_LOOP_INIT
+#define JENT_HASH_LOOP_INIT 3
+#endif
+
+/*
+ * Oversampling rate: This value defines the default oversampling rate. The
+ * OSR defines the global heuristic entropy rate of 1/OSR.
+ *
+ * It is permissible to configure this value differently at compile time.
+ *
+ * This value is applied if the Jitter RNG:
+ * - is instantiated with an OSR of 0 provided to the initialization API
+ *
+ * During initial health tests or jent_read_entropy_safe, the RNG instance
+ * may re-initialize with an incremented OSR, which stops at JENT_OSR_MAX
+ * and returns a failure condition. Otherwise this would run "forever".
+ * Set another value instead of the default 20, if necessary.
+ */
+#ifndef JENT_MIN_OSR
+#define JENT_MIN_OSR	3
+#endif
+
+#ifndef JENT_MAX_OSR
+#define JENT_MAX_OSR	20
+#endif
+
+/***************************************************************************
+ * Jitter RNG State Definition Section
+ ***************************************************************************/
+
+#define JENT_SHA3_256_SIZE_DIGEST_BITS	256
+#define JENT_SHA3_256_SIZE_DIGEST	(JENT_SHA3_256_SIZE_DIGEST_BITS >> 3)
+
+/*
+ * The output 256 bits can receive more than 256 bits of min entropy,
+ * of course, but the 256-bit output of XDRBG-256(M) can only
+ * asymptotically approach 256 bits of min entropy, not attain that bound.
+ * Random maps will tend to have output collisions, which reduces the creditable
+ * output entropy (that is what SP 800-90B Section 3.1.5.1.2 attempts to bound).
+ *
+ * The value "64" is justified in Appendix A.4 of the current 90C draft,
+ * and aligns with NIST's in "epsilon" definition in this document, which is
+ * that a string can be considered "full entropy" if you can bound the min
+ * entropy in each bit of output to at least 1-epsilon, where epsilon is
+ * required to be <= 2^(-32).
+ *
+ * The additional bit for the safety factor comes from the fact that the
+ * we want the internal state variable to have 256 + 64 bit of entropy. As this
+ * state variable is generated by one SHAKE256 operation of the input data, we
+ * loose one bit of entropy due to the SHAKE. For more details, see the NTG.1
+ * analysis provided with the big documentation.
+ */
+#define ENTROPY_SAFETY_FACTOR		(64 + 1)
+
+enum jent_startup_state {
+	jent_startup_completed,
+	jent_startup_sha3,
+	jent_startup_memory
+};
+
+/* The entropy pool */
+struct rand_data
+{
+	/* all data values that are vital to maintain the security
+	 * of the RNG are marked as SENSITIVE. A user must not
+	 * access that information while the RNG executes its loops to
+	 * calculate the next random value. */
+	void *hash_state;		/* SENSITIVE hash state entropy pool */
+	uint64_t prev_time;		/* SENSITIVE Previous time stamp */
+#define DATA_SIZE_BITS (JENT_SHA3_256_SIZE_DIGEST_BITS)
+
+#ifndef JENT_HEALTH_LAG_PREDICTOR
+	uint64_t last_delta;		/* SENSITIVE stuck test */
+	uint64_t last_delta2;		/* SENSITIVE stuck test */
+#endif /* JENT_HEALTH_LAG_PREDICTOR */
+
+	unsigned int flags;		/* Flags used to initialize */
+	unsigned int osr;		/* Oversampling rate */
+
+	/* Initialization state supporting AIS 20/31 NTG.1 */
+	enum jent_startup_state startup_state;
+
+/* The step size should be larger than the cacheline size. */
+#ifndef JENT_MEMORY_BLOCKSIZE
+# define JENT_MEMORY_BLOCKSIZE 128
+#endif
+#define JENT_MEMORY_BLOCKS(ec) ((ec->memmask + 1) / JENT_MEMORY_BLOCKSIZE)
+
+	unsigned char *mem;		/* Memory access location with size of
+					 * memmask + 1 */
+
+	uint32_t memmask;		/* Memory mask (size of memory - 1) */
+	unsigned int memlocation; 	/* Pointer to byte in *mem */
+	unsigned int memaccessloops;	/* Number of memory accesses per random
+					 * bit generation */
+
+	unsigned int hashloopcnt;	/* Hash loop count */
+
+	/* Repetition Count Test */
+	unsigned int rct_count;		/* Number of stuck values */
+	unsigned short rct_cutoff;	/* RCT intermittent cutoff */
+	unsigned short rct_cutoff_permanent; /* RCT permanent cutoff */
+
+	/* Adaptive Proportion Test for a significance level of 2^-30 */
+	unsigned int apt_cutoff;	/* Intermittent health test failure */
+	unsigned int apt_cutoff_permanent; /* Permanent health test failure */
+#define JENT_APT_WINDOW_SIZE	512	/* Data window size */
+	unsigned int apt_observations;	/* Number of collected observations in
+					 * current window. */
+	unsigned int apt_count;		/* The number of times the reference
+					 * symbol been encountered in the
+					 * window. */
+	uint64_t apt_base;		/* APT base reference */
+	unsigned int health_failure;	/* Permanent health failure */
+
+	/* RCT with memory */
+	unsigned short rct_mem_ctr;	/* Loop iteration for generating random bytes */
+	unsigned short rct_mem_nosr;	/* Minimum iteration count of measure jitter loop */
+	unsigned short rct_mem_count;	/* Number of stuck values */
+	unsigned short rct_mem_cutoff;	/* RCT intermittent cutoff */
+	unsigned short rct_mem_cutoff_permanent; /* RCT permanent cutoff */
+
+	unsigned int apt_base_set:1;	/* APT base reference set? */
+	unsigned int fips_enabled:1;
+	unsigned int enable_notime:1;	/* Use internal high-res timer */
+	unsigned int max_mem_set:1;	/* Maximum memory configured by user */
+	unsigned int in_recovery:1;	/* Flag to indicate a recovery op. */
+
+#ifdef JENT_CONF_ENABLE_INTERNAL_TIMER
+	volatile uint8_t notime_interrupt;	/* indicator to interrupt ctr */
+	volatile uint64_t notime_timer;		/* high-res timer mock-up */
+	uint64_t notime_prev_timer;		/* previous timer value */
+	void *notime_thread_ctx;		/* register thread data */
+#endif /* JENT_CONF_ENABLE_INTERNAL_TIMER */
+
+	uint64_t jent_common_timer_gcd;	/* Common divisor for all time deltas */
+
+#ifdef JENT_HEALTH_LAG_PREDICTOR
+	/* Lag predictor test to look for re-occurring patterns. */
+
+	/* The lag global cutoff selected based on the selection of osr. */
+	unsigned int lag_global_cutoff;
+
+	/* The lag local cutoff selected based on the selection of osr. */
+	unsigned int lag_local_cutoff;
+
+	/*
+	 * The number of times the lag predictor was correct. Compared to the
+	 * global cutoff.
+	 */
+	unsigned int lag_prediction_success_count;
+
+	/*
+	 * The size of the current run of successes. Compared to the local
+	 * cutoff.
+	 */
+	unsigned int lag_prediction_success_run;
+
+	/*
+	 * The total number of collected observations since the health test was
+	 * last reset.
+	 */
+	unsigned int lag_best_predictor;
+
+	/*
+	 * The total number of collected observations since the health test was
+	 * last reset.
+	 */
+	unsigned int lag_observations;
+
+	/*
+	 * This is the size of the window used by the predictor. The predictor
+	 * is reset between windows.
+	 */
+#define JENT_LAG_WINDOW_SIZE (1U<<17)
+
+	/*
+	 * The amount of history to base predictions on. This must be a power
+	 * of 2. Must be 4 or greater.
+	 */
+#define JENT_LAG_HISTORY_SIZE 8
+#define JENT_LAG_MASK (JENT_LAG_HISTORY_SIZE - 1)
+
+	/* The delta history for the lag predictor. */
+	uint64_t lag_delta_history[JENT_LAG_HISTORY_SIZE];
+
+	/* The scoreboard that tracks how successful each predictor lag is. */
+	unsigned int lag_scoreboard[JENT_LAG_HISTORY_SIZE];
+#endif /* JENT_HEALTH_LAG_PREDICTOR */
+};
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* _JITTERENTROPY_INTERNAL_H */
diff --git a/src/jitterentropy-noise.c b/src/jitterentropy-noise.c
new file mode 100644
index 00000000000..3c05a047f6b
--- /dev/null
+++ b/src/jitterentropy-noise.c
@@ -0,0 +1,627 @@
+/* Jitter RNG: Noise Sources
+ *
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include "jitterentropy-noise.h"
+#include "jitterentropy-health.h"
+#include "jitterentropy-timer.h"
+#include "jitterentropy-sha3.h"
+
+/***************************************************************************
+ * Noise sources
+ ***************************************************************************/
+
+/*
+ * Structure of the intermediary buffer:
+ *
+ * | time delta | domain separator | hash loop hash | 0 ... |
+ *
+ * Note, this buffer is truncted to the current rate size which implies that
+ * data with entropy must be placed at a location to guarantee they are not
+ * truncated off.
+ */
+#define JENT_SIZEOF_TIMEDELTA		(sizeof(uint64_t))
+#define JENT_SIZEOF_DOMAINSEPARATOR	(sizeof(uint8_t))
+#define JENT_SIZEOF_HASH_BLOCK		(JENT_SHA3_256_SIZE_DIGEST)
+#define JENT_SIZEOF_INTERMEDIARY_DATA	(JENT_SIZEOF_TIMEDELTA +               \
+					 JENT_SIZEOF_DOMAINSEPARATOR +         \
+					 JENT_SIZEOF_HASH_BLOCK)
+
+/* Intemediary is as big as the maximum rate it will be read with */
+#define JENT_SIZEOF_INTERMEDIARY	(JENT_SHA3_256_SIZE_BLOCK)
+
+#define JENT_OFFSET_TIMEDELTA		(0)
+#define JENT_OFFSET_DOMAINSEPARATOR                                            \
+	(JENT_OFFSET_TIMEDELTA + JENT_SIZEOF_TIMEDELTA)
+#define JENT_OFFSET_HASH_BLOCK                                                 \
+	(JENT_OFFSET_DOMAINSEPARATOR + JENT_SIZEOF_DOMAINSEPARATOR)
+
+/**
+ * Insert a data block into the entropy pool
+ *
+ * The function inserts the intermediary buffer and the time delta together
+ * into the entropy pool. The intermediary buffer is of exact the SHA3-256 rate
+ * size to ensure that always one Keccak operation is triggered.
+ *
+ * Note, this function also clears the intermediary buffer immediately after it
+ * was injected into the entropy pool.
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] time_delta the time delta raw entropy value
+ * @param[in] intermediary buffer that may hold other data
+ */
+static void jent_hash_insert(struct rand_data *ec, uint64_t time_delta,
+			     uint8_t intermediary[JENT_SIZEOF_INTERMEDIARY])
+{
+	/*
+	 * Insert the time stamp into the intermediary buffer after the message
+	 * digest of the intermediate data.
+	 */
+	memcpy(intermediary + JENT_OFFSET_TIMEDELTA,
+	       (uint8_t *)&time_delta, sizeof(uint64_t));
+
+	BUILD_BUG_ON(JENT_SIZEOF_INTERMEDIARY < JENT_SIZEOF_INTERMEDIARY_DATA);
+
+	/*
+	 * Inject the data from the intermediary buffer, including the hash we
+	 * are using for timing, and the time stamp. Only the time is considered
+	 * to contain any entropy. The intermediary buffer is exactly rate-size
+	 * to always cause a Keccak operation.
+	 *
+	 * This operation seeds the XDRBG conditioning component as follows:
+	 *
+	 * XDRBG reseed:
+	 * V ← XOF( encode(( V' || seed ), α, 1), |V| )
+	 *
+	 * where
+	 *
+	 * seed ← (intermediary_0 || intermediary_1 || ... ||
+	 *	   intermediary_[(osr + safety_factor)*256])
+	 */
+	jent_sha3_update(ec->hash_state, intermediary,
+			 jent_sha3_rate(ec->hash_state));
+	jent_memset_secure(intermediary, JENT_SIZEOF_INTERMEDIARY);
+}
+
+/**
+ * Hash loop noise source -- this is the noise source based on the CPU
+ * 			     execution time jitter
+ *
+ * @param[in] ec entropy collector struct
+ * @param[in] loop_cnt if a value not equal to 0 is set, use the given value as
+ *		  number of loops to perform the hash operation
+ * @param[in] stuck Is the time delta identified as stuck?
+ */
+static void jent_hash_loop(struct rand_data *ec,
+			   uint8_t intermediary[JENT_SIZEOF_INTERMEDIARY],
+			   uint64_t loop_cnt)
+{
+	HASH_CTX_ON_STACK(ctx);
+	uint8_t *digest = intermediary + JENT_OFFSET_HASH_BLOCK;
+	uint64_t j = 0;
+
+	/*
+	 * allow caller to set the counter
+	 */
+	uint64_t hash_loop_cnt = loop_cnt ? loop_cnt : ec->hashloopcnt;
+
+	BUILD_BUG_ON(JENT_HASH_LOOP_DEFAULT < 1);
+	BUILD_BUG_ON(JENT_HASH_LOOP_INIT < 1);
+
+	jent_sha3_256_init(&ctx);
+
+	/*
+	 * This loop fills a buffer which is injected into the entropy pool.
+	 * The main reason for this loop is to execute something over which we
+	 * can perform a timing measurement. The injection of the resulting
+	 * data into the pool is performed to ensure the result is used and
+	 * the compiler cannot optimize the loop away in case the result is not
+	 * used at all. Yet that data is considered "additional information"
+	 * considering the terminology from SP800-90A without any entropy.
+	 *
+	 * Note, it does not matter which or how much data you inject, we are
+	 * interested in one Keccack1600 compression operation performed with
+	 * the sha3_final.
+	 */
+	for (j = 0; j < hash_loop_cnt; j++) {
+		/* Limit data size to prevent Keccak operation during update */
+		jent_sha3_update(&ctx, digest, JENT_SHA3_256_SIZE_DIGEST);
+		jent_sha3_update(&ctx, (uint8_t *)&ec->rct_count,
+				 sizeof(ec->rct_count));
+		jent_sha3_update(&ctx, (uint8_t *)&ec->apt_cutoff,
+				 sizeof(ec->apt_cutoff));
+		jent_sha3_update(&ctx, (uint8_t *)&ec->apt_observations,
+				 sizeof(ec->apt_observations));
+		jent_sha3_update(&ctx, (uint8_t *)&ec->apt_count,
+				 sizeof(ec->apt_count));
+		jent_sha3_update(&ctx,(uint8_t *) &ec->apt_base,
+				 sizeof(ec->apt_base));
+		jent_sha3_update(&ctx,(uint8_t *) &ec->rct_mem_count,
+				 sizeof(ec->rct_mem_count));
+		jent_sha3_update(&ctx, (uint8_t *)&j, sizeof(uint64_t));
+		jent_sha3_final(&ctx, digest);
+	}
+
+	jent_memset_secure(&ctx, JENT_SHA_MAX_CTX_SIZE);
+}
+
+static inline uint32_t uint32rotl(const uint32_t x, int k)
+{
+	return (x << k) | (x >> (32 - k));
+}
+
+static inline uint32_t xoshiro128starstar(uint32_t *s)
+{
+	const uint32_t result = uint32rotl(s[1] * 5, 7) * 9;
+	const uint32_t t = s[1] << 9;
+
+	s[2] ^= s[0];
+	s[3] ^= s[1];
+	s[1] ^= s[2];
+	s[0] ^= s[3];
+
+	s[2] ^= t;
+
+	s[3] = uint32rotl(s[3], 11);
+
+	return result;
+}
+
+/**
+ * Memory access noise source -- this is the noise source based on the memory
+ *				 access time jitter
+ *
+ * @param[in] ec entropy collector struct
+ * @param[in] loop_cnt if a value not equal to 0 is set, use the given value as
+ *		  number of loops to perform the hash operation
+ */
+static void jent_memaccess_pseudorandom(struct rand_data *ec, uint64_t loop_cnt,
+					uint64_t *current_delta)
+{
+	uint64_t i = 0, time_now_start = 0, time_now_end = 0, tmp_delta = 0;
+	union {
+		uint32_t u[4];
+		uint8_t b[sizeof(uint32_t) * 4];
+	} prngState = { .u = {0x8e93eec0, 0xce65608a, 0xa8d46b46, 0xe83cef69} };
+	uint32_t addressMask;
+
+	/*
+	 * allow caller to set the counter
+	 */
+	uint64_t mem_loop_cnt = loop_cnt ? loop_cnt : ec->memaccessloops;
+
+	if (NULL == ec || NULL == ec->mem)
+		return;
+	addressMask = ec->memmask;
+
+	/*
+	 * Mix the current data into prngState
+	 *
+	 * Any time you see a PRNG in a noise source, you should be concerned.
+	 *
+	 * The PRNG doesn’t directly produce the raw noise, it just adjusts the
+	 * location being updated. The timing of the update is part of the raw
+	 * sample. The main thing this process gets you isn’t better
+	 * “per-update” timing, it gets you mostly independent “per-update”
+	 * timing, so we can now benefit from the Central Limit Theorem!
+	 */
+	for (i = 0; i < sizeof(prngState); i++) {
+		jent_get_nstime_internal(ec, &time_now_start);
+		prngState.b[i] ^= (uint8_t)(time_now_start & 0xff);
+	}
+
+	/*
+	 * Obtain the start time of the timing measurement when requested by
+	 * the caller.
+	 */
+	if (current_delta)
+		jent_get_nstime_internal(ec, &time_now_start);
+
+	for (i = 0; i < mem_loop_cnt; i++) {
+		/* Take PRNG output to find the memory location to update. */
+		unsigned char *tmpval = ec->mem +
+					(xoshiro128starstar(prngState.u) &
+					 addressMask);
+
+		/*
+		 * memory access: just add 1 to one byte,
+		 * wrap at 255 -- memory access implies read
+		 * from and write to memory location
+		 */
+		*tmpval = (unsigned char)((*tmpval + 1) & 0xff);
+	}
+
+	/*
+	 * Calculate the execution time by measuring the end time and obtain
+	 * the time delta.
+	 */
+	if (current_delta) {
+		jent_get_nstime_internal(ec, &time_now_end);
+		tmp_delta += jent_delta(time_now_start, time_now_end) /
+					ec->jent_common_timer_gcd;
+		*current_delta = tmp_delta;
+	}
+}
+
+/**
+ * Memory Access noise source -- this is a noise source based on variations in
+ * 				 memory access times
+ *
+ * This function performs memory accesses which will add to the timing
+ * variations due to an unknown amount of CPU wait states that need to be
+ * added when accessing memory. The memory size should be larger than the L1
+ * caches as outlined in the documentation and the associated testing.
+ *
+ * The L1 cache has a very high bandwidth, albeit its access rate is  usually
+ * slower than accessing CPU registers. Therefore, L1 accesses only add minimal
+ * variations as the CPU has hardly to wait. Starting with L2, significant
+ * variations are added because L2 typically does not belong to the CPU any more
+ * and therefore a wider range of CPU wait states is necessary for accesses.
+ * L3 and real memory accesses have even a wider range of wait states. However,
+ * to reliably access either L3 or memory, the ec->mem memory must be quite
+ * large which is usually not desirable.
+ *
+ * @param[in] ec Reference to the entropy collector with the memory access data -- if
+ *	    the reference to the memory block to be accessed is NULL, this noise
+ *	    source is disabled
+ * @param[in] loop_cnt if a value not equal to 0 is set, use the given value as
+ *		  number of loops to perform the hash operation
+ */
+static void jent_memaccess_deterministic(struct rand_data *ec,
+					 uint64_t loop_cnt,
+					 uint64_t *current_delta)
+{
+	uint64_t time_now_start = 0, time_now_end = 0, tmp_delta = 0;
+	unsigned int wrap = 0;
+	uint64_t i = 0;
+
+	/*
+	 * allow caller to set the counter
+	 */
+	uint64_t mem_loop_cnt = loop_cnt ? loop_cnt : ec->memaccessloops;
+
+	if (NULL == ec || NULL == ec->mem)
+		return;
+	wrap = ec->memmask + 1;
+
+        if (current_delta)
+		jent_get_nstime_internal(ec, &time_now_start);
+
+	for (i = 0; i < mem_loop_cnt; i++) {
+		unsigned char *tmpval = ec->mem + ec->memlocation;
+
+		/*
+		 * memory access: just add 1 to one byte,
+		 * wrap at 255 -- memory access implies read
+		 * from and write to memory location
+		 */
+		*tmpval = (unsigned char)((*tmpval + 1) & 0xff);
+
+		/*
+		 * Addition of memblocksize - 1 to pointer
+		 * with wrap around logic to ensure that every
+		 * memory location is hit evenly
+		 */
+		ec->memlocation = ec->memlocation + JENT_MEMORY_BLOCKSIZE - 1;
+		ec->memlocation = ec->memlocation % wrap;
+	}
+
+	if (current_delta) {
+		jent_get_nstime_internal(ec, &time_now_end);
+		tmp_delta += jent_delta(time_now_start, time_now_end) /
+					ec->jent_common_timer_gcd;
+		*current_delta = tmp_delta;
+	}
+}
+
+/***************************************************************************
+ * Start of entropy processing logic
+ ***************************************************************************/
+/**
+ * This is the heart of the entropy generation for NTG.1 startup, invoking only
+ * the memory access noise source: calculate time deltas and use the CPU jitter
+ * in the time deltas. The jitter is injected into the entropy pool.
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] loop_cnt see jent_hash_time
+ * @param[out] ret_current_delta Test interface: return time delta - may be NULL
+ *
+ * @return: result of stuck test
+ */
+unsigned int jent_measure_jitter_ntg1_memaccess(struct rand_data *ec,
+						uint64_t loop_cnt,
+						uint64_t *ret_current_delta)
+{
+	uint8_t intermediary[JENT_SIZEOF_INTERMEDIARY] = { 0 };
+	uint64_t current_delta = 0;
+	unsigned int stuck;
+
+	/*
+	 * Now call the memory noise source with tripple the default iteration
+	 * count considering this is the only noise source.
+	 *
+	 * The call returns the execution time delta.
+	 *
+	 * For the NTG.1 discussion, the following is of interest. NTG.1
+	 * mandates that 2 separate noise sources are used. The hash loop
+	 * operation uses the variations from the CPU instructions and the L1
+	 * cache data. The memory access loop here shall deliver variations from
+	 * the L2, L3 caches or RAM. To ensure that as little as possible L1
+	 * operations are present, the xoshiro128starstar operation is not used.
+	 * The deterministic operation has less instructions and less L1
+	 * accesses. Therefore, the deterministic operation only is used here.
+	 *
+	 * Furthermore, the increase of the memory access loop by 3 (the value
+	 * below is added to the original memory access loop) to ensure that
+	 * sufficient variations from L2 are collected to meet the NTG.1
+	 * requirement of at least 240 bits of entropy from the L2/L3/RAM
+	 * accesses.
+	 */
+	jent_memaccess_deterministic(
+		ec, loop_cnt ? loop_cnt :
+			       ec->memaccessloops * JENT_MEM_ACC_LOOP_INIT,
+		&current_delta);
+
+	/*
+	 * Check whether we have a stuck measurement - and apply the health
+	 * tests.
+	 */
+	stuck = jent_stuck(ec, current_delta);
+
+	/* Domain separation */
+	intermediary[JENT_OFFSET_DOMAINSEPARATOR] = 0x01;
+
+	/* Insert the data into the entropy pool */
+	jent_hash_insert(ec, current_delta, intermediary);
+
+	/* return the raw entropy value */
+	if (ret_current_delta)
+		*ret_current_delta = current_delta;
+
+	return stuck;
+}
+
+/**
+ * This is the heart of the entropy generation for NTG.1 startup, invoking only
+ * the hash loop noise source: calculate time deltas and use the CPU jitter in
+ * the time deltas. The jitter is injected into the entropy pool.
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] loop_cnt see jent_hash_loop
+ * @param[out] ret_current_delta Test interface: return time delta - may be NULL
+ *
+ * @return: result of stuck test
+ */
+unsigned int jent_measure_jitter_ntg1_sha3(struct rand_data *ec,
+					   uint64_t loop_cnt,
+					   uint64_t *ret_current_delta)
+{
+	uint8_t intermediary[JENT_SIZEOF_INTERMEDIARY] = { 0 };
+	uint64_t time_now = 0;
+	uint64_t current_delta = 0;
+	unsigned int stuck;
+
+	/*
+	 * Get time stamp to only measure the execution time of the hash loop
+	 * to make this part an independent entropy source (even excluding the
+	 * SHA3 update to insert the data into the entropy pool).
+	 */
+	jent_get_nstime_internal(ec, &ec->prev_time);
+
+	/*
+	 * Now call the hash noise source with tripple the default iteration
+	 * count considering this is the only noise source.
+	 *
+	 * Place the digest at an offset allowing the time stamp and the
+	 * domain separator to be added before.
+	 */
+	jent_hash_loop(ec, intermediary,
+		       loop_cnt ? loop_cnt :
+				  ec->hashloopcnt * JENT_HASH_LOOP_INIT);
+
+	/*
+	 * Get time stamp and calculate time delta to previous
+	 * invocation to measure the timing variations
+	 */
+	jent_get_nstime_internal(ec, &time_now);
+	current_delta = jent_delta(ec->prev_time, time_now) /
+				   ec->jent_common_timer_gcd;
+
+	/*
+	 * Check whether we have a stuck measurement - and apply the health
+	 * tests.
+	 */
+	stuck = jent_stuck(ec, current_delta);
+
+	/* Domain separation */
+	intermediary[JENT_OFFSET_DOMAINSEPARATOR] = 0x02;
+
+	/* Insert the data into the entropy pool */
+	jent_hash_insert(ec, current_delta, intermediary);
+
+	/* return the raw entropy value */
+	if (ret_current_delta)
+		*ret_current_delta = current_delta;
+
+	return stuck;
+}
+
+/**
+ * This is the heart of the entropy generation: calculate time deltas and
+ * use the CPU jitter in the time deltas. The jitter is injected into the
+ * entropy pool.
+ *
+ * WARNING: ensure that ->prev_time is primed before using the output
+ * 	    of this function! This can be done by calling this function
+ * 	    and not using its result.
+ *
+ * @param[in] ec Reference to entropy collector
+ * @param[in] loop_cnt see jent_hash_loop
+ * @param[out] ret_current_delta Test interface: return time delta - may be NULL
+ *
+ * @return: result of stuck test
+ */
+unsigned int jent_measure_jitter(struct rand_data *ec,
+				 uint64_t loop_cnt,
+				 uint64_t *ret_current_delta)
+{
+	/* Size of intermediary ensures a Keccak operation during hash_update */
+	uint8_t intermediary[JENT_SIZEOF_INTERMEDIARY] = { 0 };
+
+	uint64_t time_now = 0;
+	uint64_t current_delta = 0;
+	unsigned int stuck;
+
+	/* Invoke memory access loop noise source */
+#ifdef JENT_RANDOM_MEMACCESS
+	jent_memaccess_pseudorandom(ec, loop_cnt, NULL);
+#else
+	jent_memaccess_deterministic(ec, loop_cnt, NULL);
+#endif
+
+	/*
+	 * Get time stamp and calculate time delta to previous
+	 * invocation to measure the timing variations
+	 */
+	jent_get_nstime_internal(ec, &time_now);
+	current_delta = jent_delta(ec->prev_time, time_now) /
+				   ec->jent_common_timer_gcd;
+	ec->prev_time = time_now;
+
+	/* Check whether we have a stuck measurement. */
+	stuck = jent_stuck(ec, current_delta);
+
+	/* Invoke hash loop noise source */
+	jent_hash_loop(ec, intermediary, loop_cnt);
+
+	/* Domain separation */
+	intermediary[JENT_OFFSET_DOMAINSEPARATOR] = 0x03;
+
+	/* Insert the data into the entropy pool */
+	jent_hash_insert(ec, current_delta, intermediary);
+
+	/* return the raw entropy value */
+	if (ret_current_delta)
+		*ret_current_delta = current_delta;
+
+	return stuck;
+}
+
+/*
+ * We multiply the loop value with ->osr to obtain the oversampling rate
+ * requested by the caller
+ */
+#define JENT_MEASURE_JITTER_LOOP_CTR(_osr, _safety_factor)                     \
+	((DATA_SIZE_BITS + (_safety_factor)) * (_osr))
+
+/*
+ * The health test RCT with memory operates on multiples of three time deltas.
+ * Therefore, round up the jitter loop counter to the nearest multiple of three.
+ */
+#define JENT_ROUNDUP_TO_THREE(x)                                               \
+	( (((x) + 2) / 3) * 3 )
+#define JENT_ADJUSTED_MEASURE_JITTER_LOOP_CTR(_osr, _safety_factor)            \
+	JENT_ROUNDUP_TO_THREE(                                                 \
+		JENT_MEASURE_JITTER_LOOP_CTR(_osr, _safety_factor))
+
+static void jent_random_data_one(
+	struct rand_data *ec,
+	unsigned int (*measure_jitter)(struct rand_data *ec,
+			               uint64_t loop_cnt,
+				       uint64_t *ret_current_delta))
+{
+	unsigned int safety_factor = 0, ctr = 0;
+
+	if (ec->fips_enabled)
+		safety_factor = ENTROPY_SAFETY_FACTOR;
+
+	/* RCT with memory: start a new iteration loop */
+	ec->rct_mem_ctr = 0;
+
+	/* Obtain number of loop iterations */
+	ec->rct_mem_nosr = (unsigned short)
+		JENT_ADJUSTED_MEASURE_JITTER_LOOP_CTR(ec->osr, safety_factor);
+
+	/* Safety measure against wrapping */
+	if (ec->rct_mem_nosr < DATA_SIZE_BITS) {
+		ec->health_failure |= JENT_RCT_MEM_FAILURE_PERMANENT;
+		return;
+	}
+
+	/* Entropy collection loop */
+	while (!jent_health_failure(ec)) {
+		/* If a stuck measurement is received, repeat measurement */
+		if (measure_jitter(ec, 0, NULL))
+			continue;
+
+		if (++ctr >= ec->rct_mem_nosr)
+			break;
+	}
+}
+
+/**
+ * Generator of one 256 bit random number
+ * Function fills rand_data->hash_state
+ *
+ * @param[in] ec Reference to entropy collector
+ */
+void jent_random_data(struct rand_data *ec)
+{
+	/*
+	 * Select which noise source to use for the entropy collection
+	 */
+	switch (ec->startup_state) {
+	case jent_startup_memory:
+		jent_random_data_one(ec, jent_measure_jitter_ntg1_memaccess);
+		ec->startup_state--;
+
+		/*
+		 * Initialize the health tests as we fall through to
+		 * independently invoke the next noise source.
+		 */
+		jent_health_init(ec, ec->flags & JENT_NTG1 ?
+				     jent_health_init_type_ntg1 :
+				     jent_health_init_type_common);
+
+		/* FALLTHROUGH */
+	case jent_startup_sha3:
+		jent_random_data_one(ec, jent_measure_jitter_ntg1_sha3);
+		ec->startup_state--;
+
+		/*
+		 * Initialize the health tests as we fall through to
+		 * independently invoke the next noise source.
+		 */
+		jent_health_init(ec, ec->flags & JENT_NTG1 ?
+				     jent_health_init_type_ntg1 :
+				     jent_health_init_type_common);
+
+		break;
+	case jent_startup_completed:
+	default:
+		/* priming of the ->prev_time value */
+		jent_measure_jitter(ec, 0, NULL);
+		jent_random_data_one(ec, jent_measure_jitter);
+	}
+}
+
+void jent_read_random_block(struct rand_data *ec, char *dst, size_t dst_len)
+{
+	jent_drbg_generate_block(ec->hash_state, (uint8_t*)dst, dst_len);
+}
diff --git a/src/jitterentropy-noise.h b/src/jitterentropy-noise.h
new file mode 100644
index 00000000000..d1ec36bb3ac
--- /dev/null
+++ b/src/jitterentropy-noise.h
@@ -0,0 +1,46 @@
+/*
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef JITTERENTROPY_NOISE_H
+#define JITTERENTROPY_NOISE_H
+
+#include "jitterentropy-internal.h"
+
+#ifdef __cplusplus
+extern "C"
+{
+#endif
+
+unsigned int jent_measure_jitter_ntg1_memaccess(struct rand_data *ec,
+						uint64_t loop_cnt,
+						uint64_t *ret_current_delta);
+unsigned int jent_measure_jitter_ntg1_sha3(struct rand_data *ec,
+					   uint64_t loop_cnt,
+					   uint64_t *ret_current_delta);
+unsigned int jent_measure_jitter(struct rand_data *ec,
+				 uint64_t loop_cnt,
+				 uint64_t *ret_current_delta);
+void jent_random_data(struct rand_data *ec);
+void jent_read_random_block(struct rand_data *ec, char *dst, size_t dst_len);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* JITTERENTROPY_NOISE_H */
diff --git a/src/jitterentropy-sha3.c b/src/jitterentropy-sha3.c
new file mode 100644
index 00000000000..327eec378c1
--- /dev/null
+++ b/src/jitterentropy-sha3.c
@@ -0,0 +1,604 @@
+/* Jitter RNG: Keccak / SHA-3 / SHAKE / XDRBG Implementation
+ *
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include "jitterentropy-sha3.h"
+#include "jitterentropy-internal.h"
+
+/***************************************************************************
+ * Message Digest Implementation
+ ***************************************************************************/
+
+/*
+ * Conversion of Little-Endian representations in byte streams - the data
+ * representation in the integer values is the host representation.
+ */
+static inline uint32_t ptr_to_le32(const uint8_t *p)
+{
+	return (uint32_t)p[0]       | (uint32_t)p[1] << 8 |
+	       (uint32_t)p[2] << 16 | (uint32_t)p[3] << 24;
+}
+
+static inline uint64_t ptr_to_le64(const uint8_t *p)
+{
+	return (uint64_t)ptr_to_le32(p) | (uint64_t)ptr_to_le32(p + 4) << 32;
+}
+
+static inline void le32_to_ptr(uint8_t *p, const uint32_t value)
+{
+	p[0] = (uint8_t)(value);
+	p[1] = (uint8_t)(value >> 8);
+	p[2] = (uint8_t)(value >> 16);
+	p[3] = (uint8_t)(value >> 24);
+}
+
+static inline void le64_to_ptr(uint8_t *p, const uint64_t value)
+{
+	le32_to_ptr(p + 4, (uint32_t)(value >> 32));
+	le32_to_ptr(p,     (uint32_t)(value));
+}
+
+/*********************************** Keccak ***********************************/
+/* state[x + y*5] */
+#define A(x, y) (x + 5 * y)
+
+static inline void jent_keccakp_theta(uint64_t s[25])
+{
+	uint64_t C[5], D[5];
+
+	/* Step 1 */
+	C[0] = s[A(0, 0)] ^ s[A(0, 1)] ^ s[A(0, 2)] ^ s[A(0, 3)] ^ s[A(0, 4)];
+	C[1] = s[A(1, 0)] ^ s[A(1, 1)] ^ s[A(1, 2)] ^ s[A(1, 3)] ^ s[A(1, 4)];
+	C[2] = s[A(2, 0)] ^ s[A(2, 1)] ^ s[A(2, 2)] ^ s[A(2, 3)] ^ s[A(2, 4)];
+	C[3] = s[A(3, 0)] ^ s[A(3, 1)] ^ s[A(3, 2)] ^ s[A(3, 3)] ^ s[A(3, 4)];
+	C[4] = s[A(4, 0)] ^ s[A(4, 1)] ^ s[A(4, 2)] ^ s[A(4, 3)] ^ s[A(4, 4)];
+
+	/* Step 2 */
+	D[0] = C[4] ^ rol64(C[1], 1);
+	D[1] = C[0] ^ rol64(C[2], 1);
+	D[2] = C[1] ^ rol64(C[3], 1);
+	D[3] = C[2] ^ rol64(C[4], 1);
+	D[4] = C[3] ^ rol64(C[0], 1);
+
+	/* Step 3 */
+	s[A(0, 0)] ^= D[0];
+	s[A(1, 0)] ^= D[1];
+	s[A(2, 0)] ^= D[2];
+	s[A(3, 0)] ^= D[3];
+	s[A(4, 0)] ^= D[4];
+
+	s[A(0, 1)] ^= D[0];
+	s[A(1, 1)] ^= D[1];
+	s[A(2, 1)] ^= D[2];
+	s[A(3, 1)] ^= D[3];
+	s[A(4, 1)] ^= D[4];
+
+	s[A(0, 2)] ^= D[0];
+	s[A(1, 2)] ^= D[1];
+	s[A(2, 2)] ^= D[2];
+	s[A(3, 2)] ^= D[3];
+	s[A(4, 2)] ^= D[4];
+
+	s[A(0, 3)] ^= D[0];
+	s[A(1, 3)] ^= D[1];
+	s[A(2, 3)] ^= D[2];
+	s[A(3, 3)] ^= D[3];
+	s[A(4, 3)] ^= D[4];
+
+	s[A(0, 4)] ^= D[0];
+	s[A(1, 4)] ^= D[1];
+	s[A(2, 4)] ^= D[2];
+	s[A(3, 4)] ^= D[3];
+	s[A(4, 4)] ^= D[4];
+}
+
+static inline void jent_keccakp_rho(uint64_t s[25])
+{
+	/* Step 1 */
+	/* s[A(0, 0)] = s[A(0, 0)]; */
+
+#define RHO_ROL(t)	(((t + 1) * (t + 2) / 2) % 64)
+	/* Step 3 */
+	s[A(1, 0)] = rol64(s[A(1, 0)], RHO_ROL(0));
+	s[A(0, 2)] = rol64(s[A(0, 2)], RHO_ROL(1));
+	s[A(2, 1)] = rol64(s[A(2, 1)], RHO_ROL(2));
+	s[A(1, 2)] = rol64(s[A(1, 2)], RHO_ROL(3));
+	s[A(2, 3)] = rol64(s[A(2, 3)], RHO_ROL(4));
+	s[A(3, 3)] = rol64(s[A(3, 3)], RHO_ROL(5));
+	s[A(3, 0)] = rol64(s[A(3, 0)], RHO_ROL(6));
+	s[A(0, 1)] = rol64(s[A(0, 1)], RHO_ROL(7));
+	s[A(1, 3)] = rol64(s[A(1, 3)], RHO_ROL(8));
+	s[A(3, 1)] = rol64(s[A(3, 1)], RHO_ROL(9));
+	s[A(1, 4)] = rol64(s[A(1, 4)], RHO_ROL(10));
+	s[A(4, 4)] = rol64(s[A(4, 4)], RHO_ROL(11));
+	s[A(4, 0)] = rol64(s[A(4, 0)], RHO_ROL(12));
+	s[A(0, 3)] = rol64(s[A(0, 3)], RHO_ROL(13));
+	s[A(3, 4)] = rol64(s[A(3, 4)], RHO_ROL(14));
+	s[A(4, 3)] = rol64(s[A(4, 3)], RHO_ROL(15));
+	s[A(3, 2)] = rol64(s[A(3, 2)], RHO_ROL(16));
+	s[A(2, 2)] = rol64(s[A(2, 2)], RHO_ROL(17));
+	s[A(2, 0)] = rol64(s[A(2, 0)], RHO_ROL(18));
+	s[A(0, 4)] = rol64(s[A(0, 4)], RHO_ROL(19));
+	s[A(4, 2)] = rol64(s[A(4, 2)], RHO_ROL(20));
+	s[A(2, 4)] = rol64(s[A(2, 4)], RHO_ROL(21));
+	s[A(4, 1)] = rol64(s[A(4, 1)], RHO_ROL(22));
+	s[A(1, 1)] = rol64(s[A(1, 1)], RHO_ROL(23));
+}
+
+static inline void jent_keccakp_pi(uint64_t s[25])
+{
+	uint64_t t = s[A(4, 4)];
+
+	/* Step 1 */
+	/* s[A(0, 0)] = s[A(0, 0)]; */
+	s[A(4, 4)] = s[A(1, 4)];
+	s[A(1, 4)] = s[A(3, 1)];
+	s[A(3, 1)] = s[A(1, 3)];
+	s[A(1, 3)] = s[A(0, 1)];
+	s[A(0, 1)] = s[A(3, 0)];
+	s[A(3, 0)] = s[A(3, 3)];
+	s[A(3, 3)] = s[A(2, 3)];
+	s[A(2, 3)] = s[A(1, 2)];
+	s[A(1, 2)] = s[A(2, 1)];
+	s[A(2, 1)] = s[A(0, 2)];
+	s[A(0, 2)] = s[A(1, 0)];
+	s[A(1, 0)] = s[A(1, 1)];
+	s[A(1, 1)] = s[A(4, 1)];
+	s[A(4, 1)] = s[A(2, 4)];
+	s[A(2, 4)] = s[A(4, 2)];
+	s[A(4, 2)] = s[A(0, 4)];
+	s[A(0, 4)] = s[A(2, 0)];
+	s[A(2, 0)] = s[A(2, 2)];
+	s[A(2, 2)] = s[A(3, 2)];
+	s[A(3, 2)] = s[A(4, 3)];
+	s[A(4, 3)] = s[A(3, 4)];
+	s[A(3, 4)] = s[A(0, 3)];
+	s[A(0, 3)] = s[A(4, 0)];
+	s[A(4, 0)] = t;
+}
+
+static inline void jent_keccakp_chi(uint64_t s[25])
+{
+	uint64_t t0[5], t1[5];
+
+	t0[0] = s[A(0, 0)];
+	t0[1] = s[A(0, 1)];
+	t0[2] = s[A(0, 2)];
+	t0[3] = s[A(0, 3)];
+	t0[4] = s[A(0, 4)];
+
+	t1[0] = s[A(1, 0)];
+	t1[1] = s[A(1, 1)];
+	t1[2] = s[A(1, 2)];
+	t1[3] = s[A(1, 3)];
+	t1[4] = s[A(1, 4)];
+
+	s[A(0, 0)] ^= ~s[A(1, 0)] & s[A(2, 0)];
+	s[A(0, 1)] ^= ~s[A(1, 1)] & s[A(2, 1)];
+	s[A(0, 2)] ^= ~s[A(1, 2)] & s[A(2, 2)];
+	s[A(0, 3)] ^= ~s[A(1, 3)] & s[A(2, 3)];
+	s[A(0, 4)] ^= ~s[A(1, 4)] & s[A(2, 4)];
+
+	s[A(1, 0)] ^= ~s[A(2, 0)] & s[A(3, 0)];
+	s[A(1, 1)] ^= ~s[A(2, 1)] & s[A(3, 1)];
+	s[A(1, 2)] ^= ~s[A(2, 2)] & s[A(3, 2)];
+	s[A(1, 3)] ^= ~s[A(2, 3)] & s[A(3, 3)];
+	s[A(1, 4)] ^= ~s[A(2, 4)] & s[A(3, 4)];
+
+	s[A(2, 0)] ^= ~s[A(3, 0)] & s[A(4, 0)];
+	s[A(2, 1)] ^= ~s[A(3, 1)] & s[A(4, 1)];
+	s[A(2, 2)] ^= ~s[A(3, 2)] & s[A(4, 2)];
+	s[A(2, 3)] ^= ~s[A(3, 3)] & s[A(4, 3)];
+	s[A(2, 4)] ^= ~s[A(3, 4)] & s[A(4, 4)];
+
+	s[A(3, 0)] ^= ~s[A(4, 0)] & t0[0];
+	s[A(3, 1)] ^= ~s[A(4, 1)] & t0[1];
+	s[A(3, 2)] ^= ~s[A(4, 2)] & t0[2];
+	s[A(3, 3)] ^= ~s[A(4, 3)] & t0[3];
+	s[A(3, 4)] ^= ~s[A(4, 4)] & t0[4];
+
+	s[A(4, 0)] ^= ~t0[0] & t1[0];
+	s[A(4, 1)] ^= ~t0[1] & t1[1];
+	s[A(4, 2)] ^= ~t0[2] & t1[2];
+	s[A(4, 3)] ^= ~t0[3] & t1[3];
+	s[A(4, 4)] ^= ~t0[4] & t1[4];
+}
+
+static const uint64_t jent_keccakp_iota_vals[] = {
+	0x0000000000000001ULL, 0x0000000000008082ULL, 0x800000000000808aULL,
+	0x8000000080008000ULL, 0x000000000000808bULL, 0x0000000080000001ULL,
+	0x8000000080008081ULL, 0x8000000000008009ULL, 0x000000000000008aULL,
+	0x0000000000000088ULL, 0x0000000080008009ULL, 0x000000008000000aULL,
+	0x000000008000808bULL, 0x800000000000008bULL, 0x8000000000008089ULL,
+	0x8000000000008003ULL, 0x8000000000008002ULL, 0x8000000000000080ULL,
+	0x000000000000800aULL, 0x800000008000000aULL, 0x8000000080008081ULL,
+	0x8000000000008080ULL, 0x0000000080000001ULL, 0x8000000080008008ULL
+};
+
+static inline void jent_keccakp_iota(uint64_t s[25], unsigned int round)
+{
+	s[0] ^= jent_keccakp_iota_vals[round];
+}
+
+static inline void jent_keccakp_1600(uint64_t s[25])
+{
+	unsigned int round;
+
+	for (round = 0; round < 24; round++) {
+		jent_keccakp_theta(s);
+		jent_keccakp_rho(s);
+		jent_keccakp_pi(s);
+		jent_keccakp_chi(s);
+		jent_keccakp_iota(s, round);
+	}
+}
+
+/*********************************** SHA-3 ************************************/
+
+static inline void jent_sha3_init(struct jent_sha_ctx *ctx)
+{
+	unsigned int i;
+
+	for (i = 0; i < 25; i++)
+		ctx->state[i] = 0;
+	ctx->msg_len = 0;
+}
+
+void jent_sha3_256_init(struct jent_sha_ctx *ctx)
+{
+	jent_sha3_init(ctx);
+
+	ctx->r = JENT_SHA3_256_SIZE_BLOCK;
+	ctx->rword = JENT_SHA3_256_SIZE_BLOCK / sizeof(uint64_t);
+	ctx->digestsize = JENT_SHA3_256_SIZE_DIGEST;
+	ctx->padding = 0x06;
+}
+
+void jent_shake256_init(struct jent_sha_ctx *ctx)
+{
+	jent_sha3_init(ctx);
+
+	ctx->r = JENT_SHA3_256_SIZE_BLOCK;
+	ctx->rword = JENT_SHA3_256_SIZE_BLOCK / sizeof(uint64_t);
+	ctx->digestsize = 0;
+	ctx->padding = 0x1f;
+	ctx->initially_seeded = 0;
+}
+
+static inline void jent_sha3_fill_state(struct jent_sha_ctx *ctx,
+					const uint8_t *in)
+{
+	unsigned int i;
+
+	for (i = 0; i < ctx->rword; i++) {
+		ctx->state[i]  ^= ptr_to_le64(in);
+		in += 8;
+	}
+}
+
+void jent_sha3_update(struct jent_sha_ctx *ctx, const uint8_t *in, size_t inlen)
+{
+	size_t partial = ctx->msg_len % ctx->r;
+
+	ctx->msg_len += inlen;
+
+	/* Sponge absorbing phase */
+
+	/* Check if we have a partial block stored */
+	if (partial) {
+		size_t todo = ctx->r - partial;
+
+		/*
+		 * If the provided data is small enough to fit in the partial
+		 * buffer, copy it and leave it unprocessed.
+		 */
+		if (inlen < todo) {
+			memcpy(ctx->partial + partial, in, inlen);
+			return;
+		}
+
+		/*
+		 * The input data is large enough to fill the entire partial
+		 * block buffer. Thus, we fill it and transform it.
+		 */
+		memcpy(ctx->partial + partial, in, todo);
+		inlen -= todo;
+		in += todo;
+
+		jent_sha3_fill_state(ctx, ctx->partial);
+		jent_keccakp_1600(ctx->state);
+	}
+
+	/* Perform a transformation of full block-size messages */
+	for (; inlen >= ctx->r; inlen -= ctx->r, in += ctx->r) {
+		jent_sha3_fill_state(ctx, in);
+		jent_keccakp_1600(ctx->state);
+	}
+
+	/* If we have data left, copy it into the partial block buffer */
+	memcpy(ctx->partial, in, inlen);
+}
+
+void jent_sha3_final(struct jent_sha_ctx *ctx, uint8_t *digest)
+{
+	size_t partial = ctx->msg_len % ctx->r;
+	unsigned int i;
+
+	/* Final round in sponge absorbing phase */
+
+	/* Fill the unused part of the partial buffer with zeros */
+	memset(ctx->partial + partial, 0, ctx->r - partial);
+
+	/*
+	 * Add the leading and trailing bit as well as the 01 bits for the
+	 * SHA-3 suffix.
+	 */
+	ctx->partial[partial] = ctx->padding;
+	ctx->partial[ctx->r - 1] |= 0x80;
+
+	/* Final transformation */
+	jent_sha3_fill_state(ctx, ctx->partial);
+	jent_keccakp_1600(ctx->state);
+
+	/*
+	 * Sponge squeeze phase - This squeeze implementation is deliberately
+	 * short for the use in XDRBG-like constructions as it has the following
+	 * caveats compared to a general-purpose squeeze:
+	 *
+	 * * the digest size is always smaller than the rate size r as we do not
+	 *   have a loop around the jent_keccakp_1600 / copy out loop below
+	 *
+	 * * the requested digest size must be multiples of uint64_t
+	 */
+	for (i = 0; i < ctx->digestsize / 8; i++, digest += 8)
+		le64_to_ptr(digest, ctx->state[i]);
+
+	memset(ctx->partial, 0, ctx->r);
+	jent_sha3_init(ctx);
+}
+
+int jent_sha3_alloc(void **hash_state)
+{
+	struct sha_ctx *tmp;
+
+	tmp = jent_zalloc(JENT_SHA_MAX_CTX_SIZE);
+	if (!tmp)
+		return 1;
+
+	*hash_state = tmp;
+
+	return 0;
+}
+
+void jent_sha3_dealloc(void *hash_state)
+{
+	struct sha_ctx *ctx = (struct sha_ctx *)hash_state;
+
+	jent_zfree(ctx, JENT_SHA_MAX_CTX_SIZE);
+}
+
+/*********************************** XDRBG ************************************/
+
+#define JENT_XDRBG_DRNG_ENCODE_N(x) ((x) * 85)
+
+/*
+ * This operation implements XDRBG-256 as defined in [1].
+ *
+ * The output size is [0:256] bits.
+ *
+ * [1] https://leancrypto.org/papers/xdrbg.pdf
+ */
+static void jent_xdrbg256_generate_block(struct jent_sha_ctx *ctx, uint8_t *dst,
+					 size_t dst_len)
+{
+	/*
+	 * XDRBG:
+	 * 512 Bit for next state (internal memory) || 256 Bit output for user
+	 */
+	uint8_t jent_block_next_state[JENT_XDRBG_SIZE_STATE +
+				      JENT_SHA3_256_SIZE_DIGEST];
+	uint8_t encode;
+
+	/* Checking the output size */
+	BUILD_BUG_ON(JENT_SHA3_256_SIZE_DIGEST != ((DATA_SIZE_BITS / 8)));
+	/*
+	 * The XOF implementation only allows the generation of up to one
+	 * rate-size block. See the comments in the squeeze operation for
+	 * details
+	 */
+	BUILD_BUG_ON(JENT_SHA3_256_SIZE_BLOCK < sizeof(jent_block_next_state));
+	/*
+	 * The squeeze operation is limited to return multiples of uint64_t -
+	 * verify all set_digestsize values.
+	 */
+	BUILD_BUG_ON(JENT_XDRBG_SIZE_STATE % sizeof(uint64_t));
+	BUILD_BUG_ON(sizeof(jent_block_next_state) % sizeof(uint64_t));
+
+	/* The final operation automatically re-initializes the ->hash_state */
+
+	/*
+	 * XDRBG: finalize seeding
+	 *
+	 * seed is inserted with SHAKE-256 update
+	 *
+	 * initial seeding:
+	 * V ← XOF( encode(( seed ), α, 0), |V| )
+	 *
+	 * reseeding:
+	 * V ← XOF( encode(( V' || seed ), α, 1), |V| )
+	 *
+	 * The insertion of the V' is done at the end of this function for the
+	 * next finalization of the reseeding. α is defined to be empty.
+	 */
+	encode = JENT_XDRBG_DRNG_ENCODE_N(ctx->initially_seeded);
+	ctx->initially_seeded = 1;
+	jent_sha3_update(ctx, &encode, 1);
+	jent_shake256_set_digestsize(ctx, JENT_XDRBG_SIZE_STATE);
+	jent_sha3_final(ctx, jent_block_next_state);
+
+	/*
+	 * XDRBG: generate
+	 *
+	 * ℓ = dst_len which is at maximum 256 bits
+	 * T ← XOF( encode(V', α, 2), ℓ + |V| )
+	 * V ← first |V| bits of T
+	 * Σ ← last ℓ bits of T
+	 */
+	jent_sha3_update(ctx, jent_block_next_state, JENT_XDRBG_SIZE_STATE);
+	encode = JENT_XDRBG_DRNG_ENCODE_N(2);
+	jent_sha3_update(ctx, &encode, 1);
+	/*
+	 * Request a full block irrespective of the output size due to
+	 * Keccak squeeze implementation limitation.
+	 */
+	jent_shake256_set_digestsize(ctx, sizeof(jent_block_next_state));
+	jent_sha3_final(ctx, jent_block_next_state);
+
+	/* Return Σ to the caller truncated to the requested size */
+	if (dst_len)  {
+		/* Safety measure to not overflow the generated buffer */
+		if (dst_len > JENT_SHA3_256_SIZE_DIGEST)
+			dst_len = JENT_SHA3_256_SIZE_DIGEST;
+
+		memcpy(dst, jent_block_next_state + JENT_XDRBG_SIZE_STATE,
+		       dst_len);
+	}
+
+	/*
+	 * XDRBG: reseed
+	 * Set the V into the state.
+	 */
+	jent_sha3_update(ctx, jent_block_next_state, JENT_XDRBG_SIZE_STATE);
+	jent_memset_secure(jent_block_next_state,
+			   sizeof(jent_block_next_state));
+}
+
+void jent_drbg_generate_block(struct jent_sha_ctx *ctx, uint8_t *dst,
+			      size_t dst_len)
+{
+	jent_xdrbg256_generate_block(ctx, dst, dst_len);
+}
+
+/********************************** Selftest **********************************/
+
+/*
+ * The SHAKE-256 support is only needed to support the XDRBG. Therefore, it is
+ * implicitly self-tested with the XDRBG-256 self test. Yet, this self-test
+ * code for SHAKE-256 is left in here to allow implementors to activate it at
+ * their discretion. Furthermore it provides an example how to invoke the
+ * Keccak operation as a SHAKE-256 for testing and analysis.
+ */
+#if 0
+static int jent_shake256_tester(void)
+{
+	HASH_CTX_ON_STACK(ctx);
+	static const uint8_t msg[] = { 0x6C, 0x9E, 0xC8, 0x5C, 0xBA, 0xBA, 0x62,
+				       0xF5, 0xBC, 0xFE, 0xA1, 0x9E, 0xB9, 0xC9,
+				       0x20, 0x52, 0xD8, 0xFF, 0x18, 0x81, 0x52,
+				       0xE9, 0x61, 0xC1, 0xEC, 0x5C, 0x75, 0xBF,
+				       0xC3, 0xC9, 0x1C, 0x8D };
+	static const uint8_t exp[] = { 0x7d, 0x6a, 0x09, 0x6e, 0x13, 0x66, 0x1d,
+				       0x9d, 0x0e, 0xca, 0xf5, 0x38, 0x30, 0xa1,
+				       0x92, 0x87, 0xe0, 0xb3, 0x6e, 0xce, 0x48,
+				       0x82, 0xeb, 0x58, 0x0b, 0x78, 0x5c, 0x1d,
+				       0xef, 0x2d, 0xe5, 0xaa, 0x6c };
+	uint8_t act[sizeof(exp)] = { 0 };
+	unsigned int i;
+
+	jent_shake256_init(&ctx);
+	jent_sha3_update(&ctx, msg, sizeof(msg));
+	jent_shake256_set_digestsize(&ctx, sizeof(exp));
+	jent_sha3_final(&ctx, act);
+
+	for (i = 0; i < sizeof(exp); i++) {
+		if (exp[i] != act[i])
+			return 1;
+	}
+
+	return 0;
+}
+#endif
+
+static int jent_xdrbg256_tester(void)
+{
+	HASH_CTX_ON_STACK(ctx);
+	/*
+	 * Test vectors are generated using the leancrypto XDRBG implementation.
+	 */
+	static const uint8_t seed[] = {
+		0x00, 0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
+	};
+	static const uint8_t exp[] = {
+		0x51, 0xe4, 0x3c, 0xf6, 0x4b, 0xa2, 0x80, 0x77,
+		0x33, 0x1a, 0x47, 0xe3, 0xf8, 0xb4, 0x1a, 0x42,
+		0xad, 0xd3, 0xa0, 0xf2, 0x53, 0x97, 0x10, 0xdd,
+		0x6e, 0xa1, 0x16, 0x1d, 0x37, 0x8a, 0x6f, 0xb6
+	};
+	uint8_t act[sizeof(exp)] = { 0 };
+	unsigned int i;
+
+	BUILD_BUG_ON(JENT_SHA3_256_SIZE_DIGEST != sizeof(exp));
+
+	jent_shake256_init(&ctx);
+	/* Initial seed */
+	jent_sha3_update(&ctx, seed, sizeof(seed));
+	jent_xdrbg256_generate_block(&ctx, act, sizeof(act));
+	/* Reseeding */
+	jent_sha3_update(&ctx, seed, sizeof(seed));
+	jent_xdrbg256_generate_block(&ctx, act, sizeof(act));
+
+	for (i = 0; i < sizeof(exp); i++) {
+		if (exp[i] != act[i])
+			return 1;
+	}
+
+	return 0;
+}
+
+static int jent_sha3_256_tester(void)
+{
+	HASH_CTX_ON_STACK(ctx);
+	static const uint8_t msg[] = { 0x5E, 0x5E, 0xD6 };
+	static const uint8_t exp[] = {
+		0xF1, 0x6E, 0x66, 0xC0, 0x43, 0x72, 0xB4, 0xA3, 0xE1, 0xE3,
+		0x2E, 0x07, 0xC4, 0x1C, 0x03, 0x40, 0x8A, 0xD5, 0x43, 0x86,
+		0x8C, 0xC4, 0x0E, 0xC5, 0x5E, 0x00, 0xBB, 0xBB, 0xBD, 0xF5,
+		0x91, 0x1E
+	};
+	uint8_t act[sizeof(exp)] = { 0 };
+	unsigned int i;
+
+	jent_sha3_256_init(&ctx);
+	jent_sha3_update(&ctx, msg, sizeof(msg));
+	jent_sha3_final(&ctx, act);
+
+	for (i = 0; i < sizeof(exp); i++) {
+		if (exp[i] != act[i])
+			return 1;
+	}
+
+	return 0;
+}
+
+int jent_sha3_tester(void)
+{
+	if (jent_sha3_256_tester())
+		return 1;
+	return jent_xdrbg256_tester();
+}
diff --git a/src/jitterentropy-sha3.h b/src/jitterentropy-sha3.h
new file mode 100644
index 00000000000..5f109259f7c
--- /dev/null
+++ b/src/jitterentropy-sha3.h
@@ -0,0 +1,84 @@
+/*
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef JITTERENTROPY_SHA3_H
+#define JITTERENTROPY_SHA3_H
+
+#include "jitterentropy-internal.h"
+
+#ifdef __cplusplus
+extern "C"
+{
+#endif
+
+#define JENT_SHA3_SIZE_BLOCK(bits)	((1600 - 2 * bits) >> 3)
+
+#define JENT_SHA3_256_SIZE_BLOCK                                               \
+	JENT_SHA3_SIZE_BLOCK(JENT_SHA3_256_SIZE_DIGEST_BITS)
+
+#define JENT_XDRBG_SIZE_STATE		64
+
+struct jent_sha_ctx {
+	uint64_t state[25];
+	uint8_t partial[JENT_SHA3_256_SIZE_BLOCK];
+	size_t msg_len;
+	uint8_t r;
+	uint8_t rword;
+	/*
+	 * This implementation only supports up to rate-size digests for XOFs,
+	 * thus the data type can be appropriately small.
+	 */
+	uint8_t digestsize;
+	uint8_t padding;
+	uint8_t initially_seeded:1;
+};
+
+#define JENT_SHA_MAX_CTX_SIZE	(sizeof(struct jent_sha_ctx))
+#define HASH_CTX_ON_STACK(name)						       \
+	struct jent_sha_ctx name
+
+static inline unsigned int jent_sha3_rate(void *hash_state)
+{
+	struct jent_sha_ctx *ctx = hash_state;
+
+	return ctx->r;
+}
+
+void jent_sha3_256_init(struct jent_sha_ctx *ctx);
+void jent_sha3_update(struct jent_sha_ctx *ctx, const uint8_t *in,
+		      size_t inlen);
+void jent_sha3_final(struct jent_sha_ctx *ctx, uint8_t *digest);
+int jent_sha3_alloc(void **hash_state);
+void jent_sha3_dealloc(void *hash_state);
+int jent_sha3_tester(void);
+
+void jent_shake256_init(struct jent_sha_ctx *ctx);
+static inline void jent_shake256_set_digestsize(struct jent_sha_ctx *ctx,
+						unsigned int digestsize)
+{
+	ctx->digestsize = (uint8_t)digestsize;
+}
+void jent_drbg_generate_block(struct jent_sha_ctx *ctx, uint8_t *dst,
+			      size_t dst_len);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* JITTERENTROPY_SHA3_H */
diff --git a/src/jitterentropy-status.c b/src/jitterentropy-status.c
new file mode 100644
index 00000000000..47d9711e494
--- /dev/null
+++ b/src/jitterentropy-status.c
@@ -0,0 +1,154 @@
+/*
+ * Copyright (C) 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include <stdio.h>
+
+#include "jitterentropy.h"
+#include "jitterentropy-base.h"
+#include "jitterentropy-internal.h"
+
+/*
+ * Always validate the output with something like "jq -e .", when doing changes here.
+ *
+ * No JSON library is used here to keep dependencies slim and this is serialized only
+ * here.
+ */
+int jent_status(const struct rand_data *ec, char *buf, size_t buflen)
+{
+	size_t used;
+
+	if (!buf || buflen == 0)
+		return -1;
+
+	#define jent_add_to_status(...)					\
+	{								\
+		used = strlen(buf);					\
+		if (used < buflen)					\
+			snprintf(buf + used, buflen - used, __VA_ARGS__);\
+	}
+
+	/* needed as plain snprintf to make jent_add_to_status len calculation usable */
+	snprintf(buf, buflen, "{\n");
+
+	jent_add_to_status("\t\"version\": \"%u.%u.%u\",\n",
+			   JENT_MAJVERSION, JENT_MINVERSION, JENT_PATCHLEVEL)
+
+	if (!ec)
+		goto out;
+
+	/*
+	 * health
+	 */
+	jent_add_to_status("\t\"healthFailure\": {\n");
+
+	jent_add_to_status("\t\t\"apt\": {\n");
+	jent_add_to_status("\t\t\t\"intermittent\": %s,\n",
+			   ec->health_failure & JENT_APT_FAILURE ? "true" : "false");
+	jent_add_to_status("\t\t\t\"permanent\": %s\n",
+			   ec->health_failure & JENT_APT_FAILURE_PERMANENT ? "true" : "false");
+	jent_add_to_status("\t\t},\n");
+
+	jent_add_to_status("\t\t\"rct\": {\n");
+	jent_add_to_status("\t\t\t\"intermittent\": %s,\n",
+			   ec->health_failure & JENT_RCT_FAILURE ? "true" : "false");
+	jent_add_to_status("\t\t\t\"permanent\": %s\n",
+			   ec->health_failure & JENT_RCT_FAILURE_PERMANENT ? "true" : "false");
+	jent_add_to_status("\t\t},\n");
+
+	jent_add_to_status("\t\t\"rctMemory\": {\n");
+	jent_add_to_status("\t\t\t\"intermittent\": %s,\n",
+			   ec->health_failure & JENT_RCT_MEM_FAILURE ? "true" : "false");
+	jent_add_to_status("\t\t\t\"permanent\": %s\n",
+			   ec->health_failure & JENT_RCT_MEM_FAILURE_PERMANENT ? "true" : "false");
+	jent_add_to_status("\t\t}");
+
+#ifdef JENT_HEALTH_LAG_PREDICTOR
+	jent_add_to_status(",\n");
+
+	jent_add_to_status("\t\t\"lag\": {\n");
+	jent_add_to_status("\t\t\t\"intermittent\": %s,\n",
+			   ec->health_failure & JENT_LAG_FAILURE ? "true" : "false");
+	jent_add_to_status("\t\t\t\"permanent\": %s\n",
+			   ec->health_failure & JENT_LAG_FAILURE_PERMANENT ? "true" : "false");
+	jent_add_to_status("\t\t}\n");
+#else
+	jent_add_to_status("\n");
+#endif
+
+	jent_add_to_status("\t},\n");
+
+	/*
+	 * runtime environment
+	 */
+	jent_add_to_status( "\t\"runtimeEnvironment\": {\n");
+
+	jent_add_to_status("\t\t\"cpuCores\": %ld,\n", jent_ncpu());
+
+	jent_add_to_status("\t\t\"cpuCache\": {\n");
+	jent_add_to_status("\t\t\t\"l1Bytes\": %u,\n", jent_cache_size_roundup(0));
+	jent_add_to_status("\t\t\t\"allBytes\": %u\n", jent_cache_size_roundup(1));
+	jent_add_to_status("\t\t}\n");
+	jent_add_to_status("\t},\n");
+
+	/*
+	 * configuration
+	 */
+	jent_add_to_status( "\t\"configuration\": {\n");
+
+	jent_add_to_status( "\t\t\"osr\": %u,\n", ec->osr);
+	jent_add_to_status( "\t\t\"memoryBlockSizeBytes\": %u,\n", jent_memsize(ec->flags));
+
+	jent_add_to_status("\t\t\"hashLoopCount\": {\n");
+	jent_add_to_status("\t\t\t\"runtime\": %u,\n", jent_hashloop_cnt(ec->flags));
+	jent_add_to_status("\t\t\t\"initialization\": %u\n", jent_hashloop_cnt(ec->flags) * JENT_HASH_LOOP_INIT);
+	jent_add_to_status("\t\t},\n");
+
+	jent_add_to_status("\t\t\"memoryLoopCount\": {\n");
+	jent_add_to_status("\t\t\t\"runtime\": %u,\n", ec->memaccessloops);
+	jent_add_to_status("\t\t\t\"initialization\": %u\n", ec->memaccessloops * JENT_MEM_ACC_LOOP_INIT);
+	jent_add_to_status("\t\t},\n");
+
+	jent_add_to_status("\t\t\"secureMemory\": %s,\n", jent_secure_memory_supported() ? "true" : "false");
+	jent_add_to_status("\t\t\"internalTimer\": %s,\n", ec->enable_notime ? "true" : "false");
+	jent_add_to_status("\t\t\"fipsMode\": %s,\n", ec->fips_enabled ? "true" : "false");
+	jent_add_to_status("\t\t\"ntg1Mode\": %s,\n", !!(ec->flags & JENT_NTG1) ? "true" : "false");
+
+	jent_add_to_status("\t\t\"flags\": {\n");
+	jent_add_to_status("\t\t\t\"JENT_DISABLE_MEMORY_ACCESS\": %s,\n",
+		 !!(ec->flags & JENT_DISABLE_MEMORY_ACCESS) ? "true" : "false");
+	jent_add_to_status("\t\t\t\"JENT_FORCE_INTERNAL_TIMER\": %s,\n",
+		 !!(ec->flags & JENT_FORCE_INTERNAL_TIMER) ? "true" : "false");
+	jent_add_to_status("\t\t\t\"JENT_DISABLE_INTERNAL_TIMER\": %s,\n",
+		 !!(ec->flags & JENT_DISABLE_INTERNAL_TIMER) ? "true" : "false");
+	jent_add_to_status("\t\t\t\"JENT_FORCE_FIPS\": %s,\n",
+		 !!(ec->flags & JENT_FORCE_FIPS) ? "true" : "false");
+	jent_add_to_status("\t\t\t\"JENT_NTG1\": %s,\n",
+		 !!(ec->flags & JENT_NTG1) ? "true" : "false");
+	jent_add_to_status("\t\t\t\"JENT_CACHE_ALL\": %s\n",
+		 !!(ec->flags & JENT_CACHE_ALL) ? "true" : "false");
+	jent_add_to_status("\t\t}\n");
+	jent_add_to_status("\t}\n");
+
+out:
+	jent_add_to_status("}\n");
+
+	used = strlen(buf);
+	return (used >= buflen - 1) ? -1 : 0;
+#undef jent_add_to_status
+}
diff --git a/src/jitterentropy-timer.c b/src/jitterentropy-timer.c
new file mode 100644
index 00000000000..77f732e90d0
--- /dev/null
+++ b/src/jitterentropy-timer.c
@@ -0,0 +1,296 @@
+/* Jitter RNG: Internal timer implementation
+ *
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include "jitterentropy-base.h"
+#include "jitterentropy-timer.h"
+
+/* Timer-less entropy source */
+#ifdef JENT_CONF_ENABLE_INTERNAL_TIMER
+
+#ifdef JENT_PTHREAD
+#include <pthread.h>
+struct jent_notime_ctx {
+	pthread_attr_t notime_pthread_attr;     /* pthreads library */
+	pthread_t notime_thread_id;             /* pthreads thread ID */
+};
+#else
+#include <threads.h>
+struct jent_notime_ctx {
+	thrd_t notime_thread_id;                /* thread ID */
+};
+#endif
+
+/***************************************************************************
+ * Thread handler
+ ***************************************************************************/
+
+JENT_PRIVATE_STATIC
+int jent_notime_init(void **ctx)
+{
+	struct jent_notime_ctx *thread_ctx;
+	long ncpu = jent_ncpu();
+
+	if (ncpu < 0)
+		return (int)ncpu;
+
+	/* We need at least two CPUs to enable the timer thread */
+	if (ncpu < 2)
+		return -ENOENT;
+
+	thread_ctx = jent_zalloc(sizeof(struct jent_notime_ctx));
+	if (!thread_ctx)
+		return -ENOMEM;
+
+	*ctx = thread_ctx;
+
+	return 0;
+}
+
+JENT_PRIVATE_STATIC
+void jent_notime_fini(void *ctx)
+{
+	struct jent_notime_ctx *thread_ctx = (struct jent_notime_ctx *)ctx;
+
+	if (thread_ctx)
+		jent_zfree(thread_ctx, sizeof(struct jent_notime_ctx));
+}
+
+#else /* JENT_CONF_ENABLE_INTERNAL_TIMER */
+
+int jent_notime_init(void **ctx) { (void)ctx; return 0; }
+void jent_notime_fini(void *ctx) { (void)ctx; }
+
+#endif /* JENT_CONF_ENABLE_INTERNAL_TIMER */
+
+#ifdef JENT_CONF_ENABLE_INTERNAL_TIMER
+
+static int jent_notime_start(void *ctx,
+#ifdef JENT_PTHREAD
+			    void *(*start_routine) (void *),
+#else
+			    int (*start_routine) (void *),
+#endif
+			    void *arg)
+{
+	struct jent_notime_ctx *thread_ctx = (struct jent_notime_ctx *)ctx;
+#ifdef JENT_PTHREAD
+	int ret;
+#endif
+
+	if (!thread_ctx)
+		return -EINVAL;
+
+#ifdef JENT_PTHREAD
+	ret = -pthread_attr_init(&thread_ctx->notime_pthread_attr);
+	if (ret)
+		return ret;
+	return -pthread_create(&thread_ctx->notime_thread_id,
+			       &thread_ctx->notime_pthread_attr,
+			       start_routine, arg);
+#else
+	switch (thrd_create(&thread_ctx->notime_thread_id, start_routine, arg)) {
+	case thrd_success:
+		return 0;
+	case thrd_nomem:
+		return -ENOMEM;
+	case thrd_timedout:
+		return -ETIMEDOUT;
+	case thrd_busy:
+		return -EBUSY;
+	case thrd_error:
+	default:
+		return -EINVAL;
+	}
+#endif
+}
+
+static void jent_notime_stop(void *ctx)
+{
+	struct jent_notime_ctx *thread_ctx = (struct jent_notime_ctx *)ctx;
+
+	/* defensive check */
+	if (ctx == NULL)
+		return;
+
+#ifdef JENT_PTHREAD
+	pthread_join(thread_ctx->notime_thread_id, NULL);
+	pthread_attr_destroy(&thread_ctx->notime_pthread_attr);
+#else
+	thrd_join(thread_ctx->notime_thread_id, NULL);
+#endif
+}
+
+static struct jent_notime_thread jent_notime_thread_builtin = {
+	.jent_notime_init  = jent_notime_init,
+	.jent_notime_fini  = jent_notime_fini,
+	.jent_notime_start = jent_notime_start,
+	.jent_notime_stop  = jent_notime_stop
+};
+
+/***************************************************************************
+ * Timer-less timer replacement
+ *
+ * If there is no high-resolution hardware timer available, we create one
+ * ourselves. This logic is only used when the initialization identifies
+ * that no suitable time source is available.
+ ***************************************************************************/
+
+static int jent_force_internal_timer = 0;
+static int jent_notime_switch_blocked = 0;
+
+void jent_notime_block_switch(void)
+{
+	jent_notime_switch_blocked = 1;
+}
+
+static struct jent_notime_thread *notime_thread = &jent_notime_thread_builtin;
+
+/**
+ * Timer-replacement loop
+ *
+ * @brief The measurement loop triggers the read of the value from the
+ * counter function. It conceptually acts as the low resolution
+ * samples timer from a ring oscillator.
+ */
+#ifdef JENT_PTHREAD
+static void *jent_notime_sample_timer(void *arg)
+#else
+static int jent_notime_sample_timer(void *arg)
+#endif
+{
+	struct rand_data *ec = (struct rand_data *)arg;
+
+	ec->notime_timer = 0;
+
+	while (1) {
+		if (ec->notime_interrupt)
+			goto out;
+
+		ec->notime_timer++;
+	}
+
+out:
+#ifdef JENT_PTHREAD
+	return NULL;
+#else
+	return 0;
+#endif
+}
+
+/*
+ * Enable the clock: spawn a new thread that holds a counter.
+ *
+ * Note, although creating a thread is expensive, we do that every time a
+ * caller wants entropy from us and terminate the thread afterwards. This
+ * is to ensure an attacker cannot easily identify the ticking thread.
+ */
+int jent_notime_settick(struct rand_data *ec)
+{
+	if (!ec->enable_notime || !notime_thread)
+		return 0;
+
+	ec->notime_interrupt = 0;
+	ec->notime_prev_timer = 0;
+	ec->notime_timer = 0;
+
+	return notime_thread->jent_notime_start(ec->notime_thread_ctx,
+					       jent_notime_sample_timer, ec);
+}
+
+void jent_notime_unsettick(struct rand_data *ec)
+{
+	if (!ec->enable_notime || !notime_thread)
+		return;
+
+	ec->notime_interrupt = 1;
+	notime_thread->jent_notime_stop(ec->notime_thread_ctx);
+}
+
+void jent_get_nstime_internal(struct rand_data *ec, uint64_t *out)
+{
+	if (ec->enable_notime) {
+		/*
+		 * Allow the counting thread to be initialized and guarantee
+		 * that it ticked since last time we looked.
+		 *
+		 * Note, we do not use an atomic operation here for reading
+		 * jent_notime_timer since if this integer is garbled, it even
+		 * adds to entropy. But on most architectures, read/write
+		 * of an uint64_t should be atomic anyway.
+		 */
+		while (ec->notime_timer == ec->notime_prev_timer)
+			jent_yield();
+
+		ec->notime_prev_timer = ec->notime_timer;
+		*out = ec->notime_prev_timer;
+	} else {
+		jent_get_nstime(out);
+	}
+}
+
+static inline int jent_notime_enable_thread(struct rand_data *ec)
+{
+	if (notime_thread)
+		return notime_thread->jent_notime_init(&ec->notime_thread_ctx);
+	return 0;
+}
+
+void jent_notime_disable(struct rand_data *ec)
+{
+	if (notime_thread)
+		notime_thread->jent_notime_fini(ec->notime_thread_ctx);
+}
+
+int jent_notime_enable(struct rand_data *ec, unsigned int flags)
+{
+	/* Use internal timer */
+	if (jent_force_internal_timer || (flags & JENT_FORCE_INTERNAL_TIMER)) {
+		/* Self test not run yet */
+		if (!jent_force_internal_timer &&
+		    jent_time_entropy_init(ec->osr,
+					   flags | JENT_FORCE_INTERNAL_TIMER))
+			return EHEALTH;
+
+		ec->enable_notime = 1;
+		return jent_notime_enable_thread(ec);
+	}
+
+	return 0;
+}
+
+int jent_notime_switch(struct jent_notime_thread *new_thread)
+{
+	if (jent_notime_switch_blocked)
+		return -EAGAIN;
+	notime_thread = new_thread;
+	return 0;
+}
+
+void jent_notime_force(void)
+{
+	jent_force_internal_timer = 1;
+}
+
+int jent_notime_forced(void)
+{
+	return jent_force_internal_timer;
+}
+
+#endif /* JENT_CONF_ENABLE_INTERNAL_TIMER */
diff --git a/src/jitterentropy-timer.h b/src/jitterentropy-timer.h
new file mode 100644
index 00000000000..77634bf492f
--- /dev/null
+++ b/src/jitterentropy-timer.h
@@ -0,0 +1,92 @@
+/*
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#ifndef JITTERENTROPY_TIMER_H
+#define JITTERENTROPY_TIMER_H
+
+#include "jitterentropy-internal.h"
+
+#ifdef __cplusplus
+extern "C"
+{
+#endif
+
+#ifdef JENT_CONF_ENABLE_INTERNAL_TIMER
+
+void jent_notime_block_switch(void);
+int jent_notime_settick(struct rand_data *ec);
+void jent_notime_unsettick(struct rand_data *ec);
+void jent_get_nstime_internal(struct rand_data *ec, uint64_t *out);
+int jent_notime_enable(struct rand_data *ec, unsigned int flags);
+void jent_notime_disable(struct rand_data *ec);
+int jent_notime_switch(struct jent_notime_thread *new_thread);
+void jent_notime_force(void);
+int jent_notime_forced(void);
+
+#else /* JENT_CONF_ENABLE_INTERNAL_TIMER */
+
+static inline void jent_notime_block_switch(void) { }
+
+static inline int jent_notime_settick(struct rand_data *ec)
+{
+	(void)ec;
+	return 0;
+}
+
+static inline void jent_notime_unsettick(struct rand_data *ec) { (void)ec; }
+
+static inline void jent_get_nstime_internal(struct rand_data *ec, uint64_t *out)
+{
+	(void)ec;
+	jent_get_nstime(out);
+}
+
+static inline int jent_notime_enable(struct rand_data *ec, unsigned int flags)
+{
+	(void)ec;
+
+	/* If we force the timer-less noise source, we return an error */
+	if (flags & JENT_FORCE_INTERNAL_TIMER)
+		return EHEALTH;
+
+	return 0;
+}
+
+static inline void jent_notime_disable(struct rand_data *ec)
+{
+	(void)ec;
+}
+
+static inline int jent_notime_switch(struct jent_notime_thread *new_thread)
+{
+	(void)new_thread;
+	return -1;
+}
+
+static inline void jent_notime_force(void) { }
+
+static inline int jent_notime_forced(void) { return 0; }
+
+#endif /* JENT_CONF_ENABLE_INTERNAL_TIMER */
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* JITTERENTROPY-TIMER_H */
diff --git a/tests/README.md b/tests/README.md
new file mode 100644
index 00000000000..7e722701ac6
--- /dev/null
+++ b/tests/README.md
@@ -0,0 +1,10 @@
+# Jitter RNG Tests
+
+The following Jitter RNG tests are available in the following
+directories:
+
+* `raw-entropy`: Gathering of the raw unprocessed entropy data and restart test
+  entropy data required for the SP800-90B analysis
+
+# Author
+Stephan Mueller <smueller@chronox.de>
diff --git a/tests/gcd/CMakeLists.txt b/tests/gcd/CMakeLists.txt
new file mode 100644
index 00000000000..f8b59842437
--- /dev/null
+++ b/tests/gcd/CMakeLists.txt
@@ -0,0 +1,4 @@
+add_executable(gcd gcd.c)
+target_include_directories(gcd PRIVATE ../../src)
+target_link_libraries(gcd PRIVATE ${PROJECT_NAME})
+install(TARGETS gcd)
diff --git a/tests/gcd/Makefile b/tests/gcd/Makefile
new file mode 100644
index 00000000000..0d07f050032
--- /dev/null
+++ b/tests/gcd/Makefile
@@ -0,0 +1,194 @@
+#
+# Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+#
+
+CC		?= gcc
+CFLAGS		+= -Wextra -Wall -pedantic -fPIC -O2 -std=gnu18
+#Hardening
+CFLAGS		+= -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fwrapv --param ssp-buffer-size=4 -fvisibility=hidden -fPIE -Wconversion -Wcast-align -Wmissing-field-initializers -Wshadow -Wswitch-enum
+
+#Optimizations
+CFLAGS		+= -flto
+LDFLAGS		+= -flto
+
+UNAME_S := $(shell uname -s)
+ifeq ($(UNAME_S),Linux)
+LDFLAGS		+= -Wl,-z,relro,-z,now,--as-needed -pie
+endif
+
+NAME		:= gcd
+
+DESTDIR		:=
+ETCDIR		:= /etc
+BINDIR		:= /bin
+SBINDIR		:= /sbin
+SHAREDIR	:= /usr/share/keyutils
+MANDIR		:= /usr/share/man
+MAN1		:= $(MANDIR)/man1
+MAN3		:= $(MANDIR)/man3
+MAN5		:= $(MANDIR)/man5
+MAN7		:= $(MANDIR)/man7
+MAN8		:= $(MANDIR)/man8
+INCLUDEDIR	:= /usr/include
+LN		:= ln
+LNS		:= $(LN) -sf
+STRIP		?= strip -s
+
+###############################################################################
+#
+# Define compilation options
+#
+###############################################################################
+INCLUDE_DIRS	:= ../../ ../../src
+LIBRARY_DIRS	:=
+LIBRARIES	:=
+
+CFLAGS		+= $(foreach includedir,$(INCLUDE_DIRS),-I$(includedir))
+LDFLAGS		+= $(foreach librarydir,$(LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS		+= $(foreach library,$(LIBRARIES),-l$(library))
+
+###############################################################################
+#
+# Get version name and cross check
+#
+###############################################################################
+VERFILE    := gcd.c
+
+APPMAJOR   := $(shell grep '^\#define.*MAJVERSION' $(VERFILE) | awk '{print $$3}')
+APPMINOR   := $(shell grep '^\#define.*MINVERSION' $(VERFILE) | awk '{print $$3}')
+APPPATCH   := $(shell grep '^\#define.*PATCHLEVEL' $(VERFILE) | awk '{print $$3}')
+APPVERSION := $(APPMAJOR).$(APPMINOR).$(APPPATCH)
+
+###############################################################################
+#
+# Guess at the appropriate lib directory and word size
+#
+###############################################################################
+ifeq ($(UNAME_S),Linux)
+
+ifeq ($(origin LIBDIR),undefined)
+LIBDIR		:= $(shell ldd /usr/bin/make | grep '\(/libc\.\)' | sed -e 's!.*\(/.*\)/libc[.].*!\1!')
+endif
+ifeq ($(origin USRLIBDIR),undefined)
+USRLIBDIR	:= $(patsubst /lib/%,/usr/lib/%,$(LIBDIR))
+endif
+BUILDFOR	:= $(shell file /usr/bin/make | sed -e 's!.*ELF \(32\|64\)-bit.*!\1!')-bit
+
+ifeq ($(origin CFLAGS),undefined)
+ifeq ($(BUILDFOR),32-bit)
+CFLAGS		+= -m32
+LIBDIR		:= /lib
+USRLIBDIR	:= /usr/lib
+else
+ifeq ($(BUILDFOR),64-bit)
+CFLAGS		+= -m64
+LIBDIR		:= /lib64
+USRLIBDIR	:= /usr/lib64
+endif
+endif
+endif
+
+else
+LIBDIR		:= /lib
+USRLIBDIR	:= /usr/lib
+endif
+
+
+###############################################################################
+#
+# Define files to be compiled
+#
+###############################################################################
+C_SRCS := $(wildcard *.c) ../../src/jitterentropy-gcd.c
+C_OBJS := ${C_SRCS:.c=.o}
+C_GCOV := ${C_SRCS:.c=.gcda}
+C_GCOV += ${C_SRCS:.c=.gcno}
+C_GCOV += ${C_SRCS:.c=.gcov}
+OBJS := $(C_OBJS)
+
+analyze_srcs = $(filter %.c, $(sort $(C_SRCS)))
+analyze_plists = $(analyze_srcs:%.c=%.plist)
+
+.PHONY: all scan install clean cppcheck distclean debug asanaddress asanthread leak gcov
+
+all: $(NAME)
+
+debug: CFLAGS += -g -DDEBUG
+debug: DBG-$(NAME)
+
+asanaddress: CFLAGS += -g -DDEBUG -fsanitize=address -fno-omit-frame-pointer
+asanaddress: LDFLAGS += -fsanitize=address
+asanaddress: DBG-$(NAME)
+
+asanthread: CFLAGS += -g -DDEBUG -fsanitize=thread -fno-omit-frame-pointer
+asanthread: LDFLAGS += -fsanitize=thread
+asanthread: DBG-$(NAME)
+
+leak: CFLAGS += -g -DDEBUG -fsanitize=leak -fno-omit-frame-pointer
+leak: LDFLAGS += -fsanitize=leak
+leak: DBG-$(NAME)
+
+# Compile for the use of GCOV
+# Usage after compilation: gcov <file>.c
+gcov: CFLAGS += -g -DDEBUG -fprofile-arcs -ftest-coverage
+gcov: LDFLAGS += -fprofile-arcs
+gcov: DBG-$(NAME)
+
+###############################################################################
+#
+# Build the library
+#
+##############################################################################
+
+$(NAME): $(OBJS)
+	$(CC) -o $(NAME) $(OBJS) $(LDFLAGS)
+	$(STRIP) $(NAME)
+
+DBG-$(NAME): $(OBJS)
+	$(CC) -g -DDEBUG -o $(NAME) $(OBJS) $(LDFLAGS)
+
+$(analyze_plists): %.plist: %.c
+	@echo "  CCSA  " $@
+	clang --analyze $(CFLAGS) $< -o $@
+
+scan: $(analyze_plists)
+
+cppcheck:
+	cppcheck --force -q --enable=performance --enable=warning --enable=portability *.h *.c ../lib/*.c ../lib/*.h
+
+asm:
+	$(foreach b, $(C_SRCS), $(CC) $(CFLAGS) -S -fverbose-asm -o ${b:.c=.s} $(b);)
+
+install:
+	install -m 0755 $(NAME) -D -t $(DESTDIR)$(BINDIR)/
+
+###############################################################################
+#
+# Clean
+#
+###############################################################################
+
+clean:
+	@- $(RM) $(OBJS)
+	@- $(RM) $(NAME)
+	@- $(RM) $(C_GCOV)
+	@- $(RM) *.gcov
+	@- $(RM) $(analyze_plists)
+
+distclean: clean
+
+###############################################################################
+#
+# Show variables
+#
+###############################################################################
+show_vars:
+	@echo APPVERSION=$(APPVERSION)
+	@echo DESTDIR=$(DESTDIR)
+	@echo BINDIR=$(BINDIR)
+	@echo LIBDIR=$(LIBDIR)
+	@echo USRLIBDIR=$(USRLIBDIR)
+	@echo BUILDFOR=$(BUILDFOR)
+	@echo NAME=$(NAME)
+	@echo LDFLAGS=$(LDFLAGS)
+	@echo CFLAGS=$(CFLAGS)
diff --git a/tests/gcd/gcd.c b/tests/gcd/gcd.c
new file mode 100644
index 00000000000..d7d638b110f
--- /dev/null
+++ b/tests/gcd/gcd.c
@@ -0,0 +1,72 @@
+/*
+ * Copyright (C) 2021 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include <stdio.h>
+#include <stdint.h>
+#include <inttypes.h>
+
+#include "jitterentropy-gcd.h"
+
+// Currently not used
+// #define MAJVERSION 0   /* API / ABI incompatible changes,
+// 			* functional changes that require consumer
+// 			* to be updated (as long as this number is
+// 			* zero, the API is not considered stable
+// 			* and can change without a bump of the
+// 			* major version). */
+// #define MINVERSION 1   /* API compatible, ABI may change,
+// 			* functional enhancements only, consumer
+// 			* can be left unchanged if enhancements are
+// 			* not considered. */
+// #define PATCHLEVEL 0   /* API / ABI compatible, no functional
+// 			* changes, no enhancements, bug fixes
+// 			* only. */
+
+#define ELEM 1000
+#define EXP_GCD 50ULL
+int main(int argc, char *argv[])
+{
+	uint64_t *gcd = jent_gcd_init(ELEM);
+	uint64_t val;
+	unsigned int i;
+
+	/*
+	 * Assumed over sampling rate. Equal to the default over sampling rate.
+	 */
+	const size_t osr = JENT_MIN_OSR;
+
+	(void)argc;
+	(void)argv;
+
+	for (i = 0; i < ELEM; i++)
+		jent_gcd_add_value(gcd, i * EXP_GCD, i);
+
+	if (jent_gcd_analyze(gcd, ELEM, osr))
+		return 1;
+
+	jent_gcd_fini(gcd, ELEM);
+
+	if (jent_gcd_get(&val))
+		return 2;
+
+	if (val != EXP_GCD)
+		return 3;
+
+	return 0;
+}
diff --git a/tests/raw-entropy/README.md b/tests/raw-entropy/README.md
new file mode 100644
index 00000000000..75170aa4a93
--- /dev/null
+++ b/tests/raw-entropy/README.md
@@ -0,0 +1,245 @@
+# Jitter RNG SP800-90B Entropy Analysis Tool
+
+This archive contains the SP800-90B analysis tool to be used for the Jitter RNG.
+In addition, the tool set also supports the AIS 20/31 NTG.1 entropy rate
+analysis. The tool set consists of the following individual tools:
+
+- `recording_runtime_kernelspace`: This tool is used to gather the raw entropy
+  of the Linux kernel space Jitter RNG for the SP800-90B runtime data.
+
+- `recording_restart_kernelspace`: This tool is used to gather the raw entropy
+  of the Linux kernel space Jitter RNG for the SP800-90B restart data.
+
+- `recording_userspace`: This tools is used to gather the raw entropy of
+  the user space Jitter RNG implementation for the SP800-90B runtime and
+  restart data. Also, this directory contains tools supporting NTG.1 analysis.
+
+- `validation-runtime`: This tool is used to calculate the minimum entropy
+  values compliant to SP800-90B section 3.1.3. This tool tool is to be used
+  with the user space and kernel space runtime data obtained from the
+  aforementioned `recording_*` tools. Also, tools to perform the analysis
+  for the NTG.1 compliance are provided.
+
+- `validation-restart`: This tool is used to calculate the minimum entropy
+  values for the restart test compliant to SP800-90B section 3.1.4. This tool
+  is to be used with user space and kernel space restart data obtained from the
+  aforementioned `recording_*` tools.
+
+See the README files in the different subdirectories.
+
+# Interpretation of Results
+
+## Runtime Tests
+
+The result of the data analysis performed with `validation-runtime` contains
+in the file `jent-raw-noise-0001.minentropy_FF_8bits.var.txt` at the bottom data
+like the following:
+
+```
+H_original: 2.387470
+H_bitstring: 0.337104
+
+min(H_original, 8 X H_bitstring): 2.387470
+```
+
+The last value gives you the entropy estimate per time delta. That means for one
+time delta the given number of entropy in bits is collected on average.
+
+Per default, the Jitter RNG heuristic applies 1/3 bit of entropy per
+time delta. This implies that the measurement must show that *at least* 1/3 bit
+of entropy is present. In the example above, the measurement shows that
+2.3 bits of entropy is present which implies that the available amount of
+entropy is more than what the Jitter RNG heuristic applies.
+
+## Restart Tests
+
+The results of the restart tests obtained with `validation-restart` contains
+in the file `jent-raw-noise-restart-consolidated.minentropy_FF_8bits.var.txt`
+at the bottom data like the following:
+
+```
+H_r: 0.545707
+H_c: 1.363697
+```
+
+The `H_r` provides the entropy rate for the row-wise calculation, `H_c` for
+the column-wise calculation - Ignore `H_I` in this output. To get to the actual
+entropy rate, you have to obtain the heuristic entropy rate `H_I` applying 1/OSR
+(common case) and 8/OSR (NTG.1).
+
+Now, to get to the final entropy rate, calculate:
+
+```
+min(H_r, H_c, H_I)
+```
+
+to obtain the entropy rate for the restart tests.
+
+Per default, the Jitter RNG heuristic applies 1/3 bit of entropy per
+time delta (common case). This implies that the measurement must show that 1/3
+bit of entropy is present. Unlike with the runtime tests, the restart tests
+results compares the data against the Jitter RNG's H_I value of 1/3 bits.
+Thus, the value must show 1/3 bits to show that sufficient entropy is
+provided. In the example above, the measurement shows that
+1/3 bits of entropy is present which implies that the available amount of
+entropy is more than what the Jitter RNG heuristic applies.
+
+# NTG.1 Considerations
+
+When enabling the NTG.1 operational behavior, it is possible to incur
+insufficient entropy. It is **strongly** advisable to perform the
+[assessment for insufficient entropy](#approach-to-analyze-insufficient-entropy).
+This is due to the fact that the health test is significantly more strict:
+
+- 8/OSR bits of entropy are heuristically expected to be available.
+This value must be achieved by the hash loop and memory access loop
+**independently** of each other. For details on the independent operation of
+the hash loop and memory access loop, see the design and architecture
+specification of the Jitter RNG.
+
+Note, when applying the analysis in the following, you have to compare the 
+data with the heuristic entropy value of 8/OSR. 
+
+# Approach to Analyze Insufficient Entropy
+
+The Jitter RNG does not need any specific configurations or settings. However,
+in case your entropy assessment shows that insufficient entropy is
+present (e.g. by showing that the measured entropy rate is less than 1/3) or the
+health test flags an error too often, you can perform a search whether different
+configuration values gives better entropy.
+
+## Basic Requirement For Entropy Rate
+
+To be precise, the following requirements must be met - every time the following
+refers to the "OSR" value, please consider [Oversampling Rate](#oversampling-rate): 
+
+- In all cases: The runtime and restart entropy rates given by `processdata.sh`
+  must show an entropy value that is larger than 1/OSR.
+  
+- In case of NTG.1 configuration: The runtime and restart entropy rates given by
+  `processdata_ntg1.sh` for the common case, the hash loop and the memory access
+  must show an entropy value that is larger than 8/OSR.
+
+## Background - Jitter RNG Configuration Possibilities
+
+The Jitter RNG has the following configuration options that allow altering the
+entropy rate for the hash loop and memory access loop, as well as alter the
+heuristically applied entropy rate.
+
+### Oversampling Rate
+
+The oversampling rate defines the heuristically applied entropy rate by the
+Jitter RNG. Its value defines how much raw entropy data is collected to obtain
+an output block of 256 bits that is expected to have full entropy.
+
+In addition, Its value implicitly selects the health test cutoff values and thus
+directly affects the probability that health errors are incurred.
+
+The global heuristic entropy rate is defined as 1/OSR bits of entropy per
+time delta obtained.
+
+Runtime configuration: Use the `osr` parameter during initialization
+
+Compile time configuration: Apply `-DJENT_MIN_OSR=<VALUE>` during compilation.
+
+Default value: 3
+
+Note: Runtime configuration value takes precedence over compile-time value.
+
+### Memory Access Buffer Size
+
+The buffer size defines the amount of memory allocated by the Jitter RNG to
+measure the execution timing variation over memory accesses.
+
+Rule of thumb: The larger the buffer, the higher the entropy rate.
+
+Runtime configuration: Use the `JENT_MAX_MEMSIZE_*` flags during initialization.
+
+Compile time configuration: Apply `-DJENT_DEFAULT_MEMORY_BITS=<VALUE>` during
+compilation. Note, the memory size value is 2^JENT_DEFAULT_MEMORY_BITS.
+
+Default value: 18 (resulting in 2^18 bytes)
+
+Note: Runtime configuration value takes precedence over compile-time value.
+
+Note: Compile-time value applied only if no L1-cache size is detected.
+
+### Hash Loop Iteration Count
+
+The iteration count defines the number of hash loop iterations executed to
+measure CPU instruction timing variations.
+
+Rule of thumb: The larger the iteration count, the higher the entropy rate.
+
+Runtime configuration: Us the `JENT_HASHLOOP_*` flags during initialization.
+
+Compile time configuration: Apply `-DJENT_HASH_LOOP_DEFAULT=<VALUE>` during
+compilation.
+
+Default value: 1
+
+Note: Runtime configuration value takes precedence over compile-time value.
+
+## Tool for Searching for More Entropy
+
+Prerequisites:
+
+- R-Project must be installed
+
+- [SP800-90B Statistical Tool](https://github.com/usnistgov/SP800-90B_EntropyAssessment)
+  must be installed and available pointed to by `EATOOL_NONIID` in
+  `validation-runtime/processdata_helper.sh`.
+
+It is possible that the the default setting of the Jitter RNG does not deliver
+sufficient entropy. It is possible to adjust the memory access part of the
+Jitter RNG which may deliver more entropy.
+
+To support analysis of insufficient entropy, the following tools are provided.
+The goal of those test tools is to detect the proper memory setting that is
+appropriate for your environment. One memory setting consists of two values,
+one for the number of memory blocks and one for the memory block size.
+
+- `recording_userspace/invoke_testing_hashloop.sh`: This tool generates a large
+  number of different test results for different settings for the hash loop
+  operation. Simply execute the tool without any options. The tool creates
+  test result data for each hash loop configuration option possible with the
+  Jitter RNG.
+  
+- `recording_userspace/invoke_testing_memloop.sh`: This tool generates a large
+  number of different test results for different settings for the memory access
+  operation. Simply execute the tool without any options. The tool creates
+  test result data for each memory buffer size configuration option possible
+  with the Jitter RNG.
+
+- `validation-runtime/processdata_hashloop.sh`: This tool analyzes all test
+  results created by the `recording_userspace/invoke_testing_hashloop.sh` for
+  the runtime data. It generates an overview file with all test results in
+  `minentropy_collected_hashloop.txt` as well as it provides a graphical
+  display of the entropy rates in `minentropy_collected_hashloop.pdf`. Analyze
+  it and extract the hash loop iteration count that gives you the intended
+  entropy rate.
+
+- `validation-runtime/processdata_memloop.sh`: This tool analyzes all test
+  results created by the `recording_userspace/invoke_testing_memloop.sh` for
+  the runtime data. It generates an overview file with all test results in
+  `minentropy_collected_memloop.txt` as well as it provides a graphical
+  display of the entropy rates in `minentropy_collected_memloop.pdf`. Analyze
+  it and extract the memory buffer size that gives you the intended entropy
+  rate.
+
+After you concluded the testing you have a memory buffer size and a hash loop
+iteration count that should be appropriate for you. Note, it is perfectly fine
+if only one, i.e. the hash loop count or the memory buffer size needs adjustment
+to give you the intended entropy rate as the respective other already offer
+sufficient entropy.
+
+Once you found the suitable memory setting, invoke the Jitter RNG with the
+respective option `JENT_MAX_MEMSIZE_*` as flag in `jent_entropy_init_ex` and
+`jent_entropy_collector_alloc`.
+
+Once you found the suitable hash loop setting, invoke the Jitter RNG with the
+respective option `JENT_HASHLOOP_*` as flag in `jent_entropy_init_ex` and
+`jent_entropy_collector_alloc`.
+
+# Author
+Stephan Mueller <smueller@chronox.de>
diff --git a/tests/raw-entropy/recording_restart_kernelspace/README.md b/tests/raw-entropy/recording_restart_kernelspace/README.md
new file mode 100644
index 00000000000..73ad49f0e66
--- /dev/null
+++ b/tests/raw-entropy/recording_restart_kernelspace/README.md
@@ -0,0 +1,22 @@
+# Tests of Entropy during early boot
+
+This test collects the first 1,001 entropy event values generated during boot
+of the Linux kernel. The collection of raw entropy after reboot is compliant
+to SP800-90B section 3.1.4.
+
+The test infrastructure sets the Linux system up to reboot the system
+some 1,000 times to collect these 1,001 event values.
+
+# Test procedure
+
+See boottime_test_record.sh.
+
+The result is a matrix where on each line the 1,001 successive time stamps
+of the interrupts for one boot operation are recorded.
+
+The number of lines equals to the number of reboots.
+
+# Test analysis
+
+Copy the obtained output file into results and process the result by
+invoking validation-restart-*/processdata.sh.
diff --git a/tests/raw-entropy/recording_restart_kernelspace/boottime_test_record.service b/tests/raw-entropy/recording_restart_kernelspace/boottime_test_record.service
new file mode 100644
index 00000000000..91a9c57e27a
--- /dev/null
+++ b/tests/raw-entropy/recording_restart_kernelspace/boottime_test_record.service
@@ -0,0 +1,13 @@
+# Systemd configuration file
+#
+[Unit]
+Description=Boot time test for Kernel Jitter RNG
+DefaultDependencies=no
+After=local-fs.target
+Before=sysinit.target
+
+[Service]
+ExecStart=/usr/local/sbin/boottime_test_record.sh
+
+[Install]
+WantedBy=basic.target
diff --git a/tests/raw-entropy/recording_restart_kernelspace/boottime_test_record.sh b/tests/raw-entropy/recording_restart_kernelspace/boottime_test_record.sh
new file mode 100755
index 00000000000..cce6ad17fa8
--- /dev/null
+++ b/tests/raw-entropy/recording_restart_kernelspace/boottime_test_record.sh
@@ -0,0 +1,111 @@
+#!/bin/bash
+#
+# Copyright (C) 2023 - 2026, Stephan Mueller <smueller@chronox.de>
+#
+# Test for analyzing the boot time entropy by power cycling the test machine
+# many times and record the first time stamps.
+#
+# Test execution:
+#	1. Enable kernel option `CONFIG_CRYPTO_JITTERENTROPY_TESTINTERFACE`,
+#	   enable configuration option `CONFIG_CRYPTO_USER_API_RNG`,
+#	   compile, install and reboot the kernel, and ensure that the
+#	   Linux kernel command line contains
+#	   `jitterentropy_rng.boot_raw_hires_test=1`
+#	2. Compile getrawentropy.c and install into /usr/local/sbin
+#	3. Copy this file to /usr/local/sbin and make it executable and do not
+#	   forget restorecon if applicable
+#	4. Copy boottime_test_record.service to /etc/systemd/system/
+#	5. systemctl enable boottime_test_record
+#	6. reboot and wait until reboot test completes
+#	7. Pick up $OUTFILE and analyze
+#
+# If you want to restart the test, do:
+#	1. Clean out $OUTFILE
+#	2. start with step 4 from above
+#
+# Test interruption:
+#	Boot with kernel command line option of boottime_test_stop. After this
+#	interruption, the next reboot will continue collecting data for this
+#	test. The interruption does not affect the test data.
+#
+OUTDIR="/root/results-measurements"
+OUTFILE="$OUTDIR/jent-raw-noise-restart"
+STATE="$OUTDIR/jent_state"
+TESTS=1000
+
+# Location of libkcapi helper tool
+KCAPIRNG=/usr/bin/kcapi-rng
+
+DIR=$(dirname $OUTFILE)
+if [ ! -d "$DIR" ]
+then
+	mkdir -p $DIR
+fi
+
+#testruns=$(ls $OUTFILE* | wc -l | cut -d" " -f1)
+testruns=$(cat $STATE)
+echo $((testruns+1)) > $STATE
+
+#add leading zeros
+# If leading zeros are missing, execute:
+# for i in jent_raw_noise_restart.?.data; do mv $i $(echo $i | cut -d. -f1).0000$(echo $i | cut -d. -f2).$(echo $i | cut -d. -f3) ; done
+# for i in jent_raw_noise_restart.??.data; do mv $i $(echo $i | cut -d. -f1).000$(echo $i | cut -d. -f2).$(echo $i | cut -d. -f3) ; done
+# for i in jent_raw_noise_restart.???.data; do mv $i $(echo $i | cut -d. -f1).00$(echo $i | cut -d. -f2).$(echo $i | cut -d. -f3) ; done
+# for i in jent_raw_noise_restart.????.data; do mv $i $(echo $i | cut -d. -f1).0$(echo $i | cut -d. -f2).$(echo $i | cut -d. -f3) ; done
+printf -v testruns "%05d" $testruns
+
+if [ ! -x "$KCAPIRNG" ]
+then
+	echo "Test tool $KCAPIRNG not found" > $OUTFILE.$testruns.data
+	echo "Test tool $KCAPIRNG not found"
+	testruns=$TESTS
+else
+	( (  /usr/local/sbin/getrawentropy -f /sys/kernel/debug/jitterentropy_testing/jent_raw_hires -s 1001 > $OUTFILE.$testruns.data ) & )
+	$KCAPIRNG -n "jitterentropy_rng" -b 2000
+fi
+
+testruns=$((testruns+1))
+if [ $testruns -ge $TESTS ]; then
+	systemctl stop boottime_test_record
+	systemctl disable boottime_test_record
+
+	uname -a > $OUTDIR/platform.txt &&
+	cat /proc/cpuinfo >> $OUTDIR/platform.txt &&
+	echo "" >> $OUTDIR/platform.txt &&
+	cat /proc/cpuinfo >> $OUTDIR/platform.txt &&
+	echo "" >> $OUTDIR/platform.txt &&
+	echo "lspci" >> $OUTDIR/platform.txt &&
+	lspci -vvv >> $OUTDIR/platform.txt
+
+	exit 0
+fi
+
+if (cat /proc/cmdline | grep -q boottime_test_stop) ; then
+	exit 0
+fi
+
+# cannot kexec in VM (corruptions)
+# Here's the snipped to run the VM:
+# kvm -k de -vga vmware -usbdevice tablet -name bootloop -m 768 -smp 2 \
+#      	-net nic,model=e1000,macaddr=00:50:45:00:34:0F -net user,hostfwd=tcp:127.0.0.1:24-:22
+# 	-drive file=/vm-image-bootlooptests.img,format=raw,cache=writeback -boot c
+#
+mount -t proc proc /proc > /dev/null 2>&1
+if ! grep hypervisor /proc/cpuinfo > /dev/null 2>&1 ; then
+  if [ -f /boot/vmlinuz -a -f /boot/initrd ]; then
+	e=$( cat /proc/cmdline)
+	kexec -l /boot/vmlinuz --initrd=/boot/initrd --append="$e"
+  fi
+fi
+
+# With kernel 4.9, the reboot may corrupt the file system.
+# Hence, the following lines.
+# Note, however, that it may be neccessary to enforce disc scan with outomatic repair on every reboot.
+
+sync ; sync
+mount -o remount,ro /
+
+# kexec will only return upon error, like if not set up or fail of set up.
+kexec -e
+
+reboot -f
diff --git a/tests/raw-entropy/recording_restart_kernelspace/install.sh b/tests/raw-entropy/recording_restart_kernelspace/install.sh
new file mode 100755
index 00000000000..746dd7c23a1
--- /dev/null
+++ b/tests/raw-entropy/recording_restart_kernelspace/install.sh
@@ -0,0 +1,20 @@
+#!/bin/bash
+
+#	Install the linux kernel and the service running the boottime test
+
+# Note: restorecon is needed for Fedora 
+if [ ! -x /usr/local/sbin/getrawentropy ];
+then
+	echo "getrawentropy must be installed in /usr/local/sbin"
+	exit 1
+fi
+
+cp boottime_test_record.sh /usr/local/sbin/ &&
+chmod u+x /usr/local/sbin/boottime_test_record.sh &&
+cp boottime_test_record.service /etc/systemd/system/ &&
+systemctl enable boottime_test_record &&
+restorecon -v -R /
+
+echo "To improve the reboot speed change the timeout in /etc/default/grub as follows"
+echo "GRUB_TIMEOUT=1"
+echo "Then run grub2-mkconfig to update the grub configuration file for the new setting to take effect."
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/LICENSE b/tests/raw-entropy/recording_runtime_kernelspace/LICENSE
new file mode 100644
index 00000000000..0ea5b12ab9f
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/LICENSE
@@ -0,0 +1,33 @@
+Copyright (C) 2016 - 2026, Stephan Mueller <smueller@chronox.de>
+
+Redistribution and use in source and binary forms, with or without
+modification, are permitted provided that the following conditions
+are met:
+1. Redistributions of source code must retain the above copyright
+   notice, and the entire permission notice in its entirety,
+   including the disclaimer of warranties.
+2. Redistributions in binary form must reproduce the above copyright
+   notice, this list of conditions and the following disclaimer in the
+   documentation and/or other materials provided with the distribution.
+3. The name of the author may not be used to endorse or promote
+   products derived from this software without specific prior
+   written permission.
+
+ALTERNATIVELY, this product may be distributed under the terms of
+the GNU General Public License, in which case the provisions of the GPL2
+are required INSTEAD OF the above restrictions.  (This clause is
+necessary due to a potential bad interaction between the GPL and
+the restrictions contained in a BSD-style copyright.)
+
+THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+DAMAGE.
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/LICENSE.bsd b/tests/raw-entropy/recording_runtime_kernelspace/LICENSE.bsd
new file mode 100644
index 00000000000..8a704271906
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/LICENSE.bsd
@@ -0,0 +1,26 @@
+Redistribution and use in source and binary forms, with or without
+modification, are permitted provided that the following conditions are met:
+
+    1. Redistributions of source code must retain the above copyright
+       notice, this list of conditions and the following disclaimer.
+
+    2. Redistributions in binary form must reproduce the above
+       copyright notice, this list of conditions and the following
+       disclaimer in the documentation and/or other materials provided
+       with the distribution.
+
+    3. The name of the author may not be used to endorse or promote
+       products derived from this software without specific prior
+       written permission.
+
+THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR
+IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
+WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
+DISCLAIMED. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT,
+INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
+(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
+SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
+HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT,
+STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING
+IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
+POSSIBILITY OF SUCH DAMAGE.
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/LICENSE.gplv2 b/tests/raw-entropy/recording_runtime_kernelspace/LICENSE.gplv2
new file mode 100644
index 00000000000..3912109b5cd
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/LICENSE.gplv2
@@ -0,0 +1,340 @@
+		    GNU GENERAL PUBLIC LICENSE
+		       Version 2, June 1991
+
+ Copyright (C) 1989, 1991 Free Software Foundation, Inc.
+                       51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ Everyone is permitted to copy and distribute verbatim copies
+ of this license document, but changing it is not allowed.
+
+			    Preamble
+
+  The licenses for most software are designed to take away your
+freedom to share and change it.  By contrast, the GNU General Public
+License is intended to guarantee your freedom to share and change free
+software--to make sure the software is free for all its users.  This
+General Public License applies to most of the Free Software
+Foundation's software and to any other program whose authors commit to
+using it.  (Some other Free Software Foundation software is covered by
+the GNU Library General Public License instead.)  You can apply it to
+your programs, too.
+
+  When we speak of free software, we are referring to freedom, not
+price.  Our General Public Licenses are designed to make sure that you
+have the freedom to distribute copies of free software (and charge for
+this service if you wish), that you receive source code or can get it
+if you want it, that you can change the software or use pieces of it
+in new free programs; and that you know you can do these things.
+
+  To protect your rights, we need to make restrictions that forbid
+anyone to deny you these rights or to ask you to surrender the rights.
+These restrictions translate to certain responsibilities for you if you
+distribute copies of the software, or if you modify it.
+
+  For example, if you distribute copies of such a program, whether
+gratis or for a fee, you must give the recipients all the rights that
+you have.  You must make sure that they, too, receive or can get the
+source code.  And you must show them these terms so they know their
+rights.
+
+  We protect your rights with two steps: (1) copyright the software, and
+(2) offer you this license which gives you legal permission to copy,
+distribute and/or modify the software.
+
+  Also, for each author's protection and ours, we want to make certain
+that everyone understands that there is no warranty for this free
+software.  If the software is modified by someone else and passed on, we
+want its recipients to know that what they have is not the original, so
+that any problems introduced by others will not reflect on the original
+authors' reputations.
+
+  Finally, any free program is threatened constantly by software
+patents.  We wish to avoid the danger that redistributors of a free
+program will individually obtain patent licenses, in effect making the
+program proprietary.  To prevent this, we have made it clear that any
+patent must be licensed for everyone's free use or not licensed at all.
+
+  The precise terms and conditions for copying, distribution and
+modification follow.
+
+		    GNU GENERAL PUBLIC LICENSE
+   TERMS AND CONDITIONS FOR COPYING, DISTRIBUTION AND MODIFICATION
+
+  0. This License applies to any program or other work which contains
+a notice placed by the copyright holder saying it may be distributed
+under the terms of this General Public License.  The "Program", below,
+refers to any such program or work, and a "work based on the Program"
+means either the Program or any derivative work under copyright law:
+that is to say, a work containing the Program or a portion of it,
+either verbatim or with modifications and/or translated into another
+language.  (Hereinafter, translation is included without limitation in
+the term "modification".)  Each licensee is addressed as "you".
+
+Activities other than copying, distribution and modification are not
+covered by this License; they are outside its scope.  The act of
+running the Program is not restricted, and the output from the Program
+is covered only if its contents constitute a work based on the
+Program (independent of having been made by running the Program).
+Whether that is true depends on what the Program does.
+
+  1. You may copy and distribute verbatim copies of the Program's
+source code as you receive it, in any medium, provided that you
+conspicuously and appropriately publish on each copy an appropriate
+copyright notice and disclaimer of warranty; keep intact all the
+notices that refer to this License and to the absence of any warranty;
+and give any other recipients of the Program a copy of this License
+along with the Program.
+
+You may charge a fee for the physical act of transferring a copy, and
+you may at your option offer warranty protection in exchange for a fee.
+
+  2. You may modify your copy or copies of the Program or any portion
+of it, thus forming a work based on the Program, and copy and
+distribute such modifications or work under the terms of Section 1
+above, provided that you also meet all of these conditions:
+
+    a) You must cause the modified files to carry prominent notices
+    stating that you changed the files and the date of any change.
+
+    b) You must cause any work that you distribute or publish, that in
+    whole or in part contains or is derived from the Program or any
+    part thereof, to be licensed as a whole at no charge to all third
+    parties under the terms of this License.
+
+    c) If the modified program normally reads commands interactively
+    when run, you must cause it, when started running for such
+    interactive use in the most ordinary way, to print or display an
+    announcement including an appropriate copyright notice and a
+    notice that there is no warranty (or else, saying that you provide
+    a warranty) and that users may redistribute the program under
+    these conditions, and telling the user how to view a copy of this
+    License.  (Exception: if the Program itself is interactive but
+    does not normally print such an announcement, your work based on
+    the Program is not required to print an announcement.)
+
+These requirements apply to the modified work as a whole.  If
+identifiable sections of that work are not derived from the Program,
+and can be reasonably considered independent and separate works in
+themselves, then this License, and its terms, do not apply to those
+sections when you distribute them as separate works.  But when you
+distribute the same sections as part of a whole which is a work based
+on the Program, the distribution of the whole must be on the terms of
+this License, whose permissions for other licensees extend to the
+entire whole, and thus to each and every part regardless of who wrote it.
+
+Thus, it is not the intent of this section to claim rights or contest
+your rights to work written entirely by you; rather, the intent is to
+exercise the right to control the distribution of derivative or
+collective works based on the Program.
+
+In addition, mere aggregation of another work not based on the Program
+with the Program (or with a work based on the Program) on a volume of
+a storage or distribution medium does not bring the other work under
+the scope of this License.
+
+  3. You may copy and distribute the Program (or a work based on it,
+under Section 2) in object code or executable form under the terms of
+Sections 1 and 2 above provided that you also do one of the following:
+
+    a) Accompany it with the complete corresponding machine-readable
+    source code, which must be distributed under the terms of Sections
+    1 and 2 above on a medium customarily used for software interchange; or,
+
+    b) Accompany it with a written offer, valid for at least three
+    years, to give any third party, for a charge no more than your
+    cost of physically performing source distribution, a complete
+    machine-readable copy of the corresponding source code, to be
+    distributed under the terms of Sections 1 and 2 above on a medium
+    customarily used for software interchange; or,
+
+    c) Accompany it with the information you received as to the offer
+    to distribute corresponding source code.  (This alternative is
+    allowed only for noncommercial distribution and only if you
+    received the program in object code or executable form with such
+    an offer, in accord with Subsection b above.)
+
+The source code for a work means the preferred form of the work for
+making modifications to it.  For an executable work, complete source
+code means all the source code for all modules it contains, plus any
+associated interface definition files, plus the scripts used to
+control compilation and installation of the executable.  However, as a
+special exception, the source code distributed need not include
+anything that is normally distributed (in either source or binary
+form) with the major components (compiler, kernel, and so on) of the
+operating system on which the executable runs, unless that component
+itself accompanies the executable.
+
+If distribution of executable or object code is made by offering
+access to copy from a designated place, then offering equivalent
+access to copy the source code from the same place counts as
+distribution of the source code, even though third parties are not
+compelled to copy the source along with the object code.
+
+  4. You may not copy, modify, sublicense, or distribute the Program
+except as expressly provided under this License.  Any attempt
+otherwise to copy, modify, sublicense or distribute the Program is
+void, and will automatically terminate your rights under this License.
+However, parties who have received copies, or rights, from you under
+this License will not have their licenses terminated so long as such
+parties remain in full compliance.
+
+  5. You are not required to accept this License, since you have not
+signed it.  However, nothing else grants you permission to modify or
+distribute the Program or its derivative works.  These actions are
+prohibited by law if you do not accept this License.  Therefore, by
+modifying or distributing the Program (or any work based on the
+Program), you indicate your acceptance of this License to do so, and
+all its terms and conditions for copying, distributing or modifying
+the Program or works based on it.
+
+  6. Each time you redistribute the Program (or any work based on the
+Program), the recipient automatically receives a license from the
+original licensor to copy, distribute or modify the Program subject to
+these terms and conditions.  You may not impose any further
+restrictions on the recipients' exercise of the rights granted herein.
+You are not responsible for enforcing compliance by third parties to
+this License.
+
+  7. If, as a consequence of a court judgment or allegation of patent
+infringement or for any other reason (not limited to patent issues),
+conditions are imposed on you (whether by court order, agreement or
+otherwise) that contradict the conditions of this License, they do not
+excuse you from the conditions of this License.  If you cannot
+distribute so as to satisfy simultaneously your obligations under this
+License and any other pertinent obligations, then as a consequence you
+may not distribute the Program at all.  For example, if a patent
+license would not permit royalty-free redistribution of the Program by
+all those who receive copies directly or indirectly through you, then
+the only way you could satisfy both it and this License would be to
+refrain entirely from distribution of the Program.
+
+If any portion of this section is held invalid or unenforceable under
+any particular circumstance, the balance of the section is intended to
+apply and the section as a whole is intended to apply in other
+circumstances.
+
+It is not the purpose of this section to induce you to infringe any
+patents or other property right claims or to contest validity of any
+such claims; this section has the sole purpose of protecting the
+integrity of the free software distribution system, which is
+implemented by public license practices.  Many people have made
+generous contributions to the wide range of software distributed
+through that system in reliance on consistent application of that
+system; it is up to the author/donor to decide if he or she is willing
+to distribute software through any other system and a licensee cannot
+impose that choice.
+
+This section is intended to make thoroughly clear what is believed to
+be a consequence of the rest of this License.
+
+  8. If the distribution and/or use of the Program is restricted in
+certain countries either by patents or by copyrighted interfaces, the
+original copyright holder who places the Program under this License
+may add an explicit geographical distribution limitation excluding
+those countries, so that distribution is permitted only in or among
+countries not thus excluded.  In such case, this License incorporates
+the limitation as if written in the body of this License.
+
+  9. The Free Software Foundation may publish revised and/or new versions
+of the General Public License from time to time.  Such new versions will
+be similar in spirit to the present version, but may differ in detail to
+address new problems or concerns.
+
+Each version is given a distinguishing version number.  If the Program
+specifies a version number of this License which applies to it and "any
+later version", you have the option of following the terms and conditions
+either of that version or of any later version published by the Free
+Software Foundation.  If the Program does not specify a version number of
+this License, you may choose any version ever published by the Free Software
+Foundation.
+
+  10. If you wish to incorporate parts of the Program into other free
+programs whose distribution conditions are different, write to the author
+to ask for permission.  For software which is copyrighted by the Free
+Software Foundation, write to the Free Software Foundation; we sometimes
+make exceptions for this.  Our decision will be guided by the two goals
+of preserving the free status of all derivatives of our free software and
+of promoting the sharing and reuse of software generally.
+
+			    NO WARRANTY
+
+  11. BECAUSE THE PROGRAM IS LICENSED FREE OF CHARGE, THERE IS NO WARRANTY
+FOR THE PROGRAM, TO THE EXTENT PERMITTED BY APPLICABLE LAW.  EXCEPT WHEN
+OTHERWISE STATED IN WRITING THE COPYRIGHT HOLDERS AND/OR OTHER PARTIES
+PROVIDE THE PROGRAM "AS IS" WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESSED
+OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
+MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE.  THE ENTIRE RISK AS
+TO THE QUALITY AND PERFORMANCE OF THE PROGRAM IS WITH YOU.  SHOULD THE
+PROGRAM PROVE DEFECTIVE, YOU ASSUME THE COST OF ALL NECESSARY SERVICING,
+REPAIR OR CORRECTION.
+
+  12. IN NO EVENT UNLESS REQUIRED BY APPLICABLE LAW OR AGREED TO IN WRITING
+WILL ANY COPYRIGHT HOLDER, OR ANY OTHER PARTY WHO MAY MODIFY AND/OR
+REDISTRIBUTE THE PROGRAM AS PERMITTED ABOVE, BE LIABLE TO YOU FOR DAMAGES,
+INCLUDING ANY GENERAL, SPECIAL, INCIDENTAL OR CONSEQUENTIAL DAMAGES ARISING
+OUT OF THE USE OR INABILITY TO USE THE PROGRAM (INCLUDING BUT NOT LIMITED
+TO LOSS OF DATA OR DATA BEING RENDERED INACCURATE OR LOSSES SUSTAINED BY
+YOU OR THIRD PARTIES OR A FAILURE OF THE PROGRAM TO OPERATE WITH ANY OTHER
+PROGRAMS), EVEN IF SUCH HOLDER OR OTHER PARTY HAS BEEN ADVISED OF THE
+POSSIBILITY OF SUCH DAMAGES.
+
+		     END OF TERMS AND CONDITIONS
+
+	    How to Apply These Terms to Your New Programs
+
+  If you develop a new program, and you want it to be of the greatest
+possible use to the public, the best way to achieve this is to make it
+free software which everyone can redistribute and change under these terms.
+
+  To do so, attach the following notices to the program.  It is safest
+to attach them to the start of each source file to most effectively
+convey the exclusion of warranty; and each file should have at least
+the "copyright" line and a pointer to where the full notice is found.
+
+    <one line to give the program's name and a brief idea of what it does.>
+    Copyright (C) <year>  <name of author>
+
+    This program is free software; you can redistribute it and/or modify
+    it under the terms of the GNU General Public License as published by
+    the Free Software Foundation; either version 2 of the License, or
+    (at your option) any later version.
+
+    This program is distributed in the hope that it will be useful,
+    but WITHOUT ANY WARRANTY; without even the implied warranty of
+    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+    GNU General Public License for more details.
+
+    You should have received a copy of the GNU General Public License
+    along with this program; if not, write to the Free Software
+    Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+
+
+Also add information on how to contact you by electronic and paper mail.
+
+If the program is interactive, make it output a short notice like this
+when it starts in an interactive mode:
+
+    Gnomovision version 69, Copyright (C) year name of author
+    Gnomovision comes with ABSOLUTELY NO WARRANTY; for details type `show w'.
+    This is free software, and you are welcome to redistribute it
+    under certain conditions; type `show c' for details.
+
+The hypothetical commands `show w' and `show c' should show the appropriate
+parts of the General Public License.  Of course, the commands you use may
+be called something other than `show w' and `show c'; they could even be
+mouse-clicks or menu items--whatever suits your program.
+
+You should also get your employer (if you work as a programmer) or your
+school, if any, to sign a "copyright disclaimer" for the program, if
+necessary.  Here is a sample; alter the names:
+
+  Yoyodyne, Inc., hereby disclaims all copyright interest in the program
+  `Gnomovision' (which makes passes at compilers) written by James Hacker.
+
+  <signature of Ty Coon>, 1 April 1989
+  Ty Coon, President of Vice
+
+This General Public License does not permit incorporating your program into
+proprietary programs.  If your program is a subroutine library, you may
+consider it more useful to permit linking proprietary applications with the
+library.  If this is what you want to do, use the GNU Library General
+Public License instead of this License.
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/README.md b/tests/raw-entropy/recording_runtime_kernelspace/README.md
new file mode 100644
index 00000000000..6fcec8769b8
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/README.md
@@ -0,0 +1,31 @@
+# Obtain Raw Noise Data
+
+This tool offers the collection of raw entropy from the running Linux
+kernel Jitter RNG, compliant to SP800-90B section 3.1.3
+
+To obtain raw noise data from the Jitter RNG, follow these steps:
+
+1. Ensure patch providing kernel Jitter RNG test interface is applied,
+   select `CONFIG_CRYPTO_JITTERENTROPY_TESTINTERFACE`, compile, install and
+   reboot the kernel - if you want to stimulate the generation of entropy
+   with the command below, ensure the kernel option
+   `CONFIG_CRYPTO_USER_API_RNG` is set to `m` or `y`.
+
+2. Compile getrawentropy.c as documented in that file.
+
+   NOTE: Starting from 6.13, the data size storing raw entropy has changed from
+   `u32` to `u64` in the kernel (see `crypto/jitterentropy-testing.c` and
+   check the data type of the variable `jent_testing_rb`). When the data type is
+   set to `u64` you MUST compile the tool with `-DRAW_DATATYPE_U64`.
+
+3. Execute as root to obtain the raw entropy data:
+	`getrawentropy -f /sys/kernel/debug/jitterentropy_testing/jent_raw_hires -s 1000001 > /dev/shm/jent-raw-noise-0001.data`
+
+4. In parallel to step 3, stimulate the generation of entropy, e.g. by using
+   the following command with a tool from libkcapi using the following command
+	`kcapi-rng -n "jitterentropy_rng" -b 2000000 > /dev/null`
+
+5. Process the obtained data with validation-runtime-kernel/processdata.sh
+
+   NOTE: The generated output is already in the correct format for
+   processdata.sh and does not need to be converted any more.
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/attic/Makefile.foldtime b/tests/raw-entropy/recording_runtime_kernelspace/attic/Makefile.foldtime
new file mode 100644
index 00000000000..573dddd91e7
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/attic/Makefile.foldtime
@@ -0,0 +1,31 @@
+# Compile Noise Source as user space application
+
+CC ?= gcc
+override CFLAGS +=-pedantic -Wall -Wextra -DROUNDS=100000000 -O0 -Wno-long-long
+
+program_NAME := jitterentropy-kernel-foldtime
+#program_C_SRCS := $(wildcard *.c)
+program_C_SRCS := jitterentropy-foldtime.c
+program_C_OBJS := ${program_C_SRCS:.c=.o}
+program_OBJS := $(program_C_OBJS)
+
+program_INCLUDE_DIRS :=
+program_LIBRARY_DIRS :=
+program_LIBRARIES := rt
+
+CPPFLAGS += $(foreach includedir,$(program_INCLUDE_DIRS),-I$(includedir))
+LDFLAGS += $(foreach librarydir,$(program_LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS += $(foreach library,$(program_LIBRARIES),-l$(library))
+
+.PHONY: all clean distclean
+
+all: $(program_NAME)
+
+$(program_NAME): $(program_OBJS)
+	$(CC) $(program_OBJS) -o $(program_NAME) $(LDFLAGS)
+
+clean:
+	@- $(RM) $(program_NAME)
+	@- $(RM) $(program_OBJS)
+
+distclean: clean
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/attic/Makefile.lfsrtime b/tests/raw-entropy/recording_runtime_kernelspace/attic/Makefile.lfsrtime
new file mode 100644
index 00000000000..71ace101e6f
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/attic/Makefile.lfsrtime
@@ -0,0 +1,31 @@
+# Compile Noise Source as user space application
+
+CC ?= gcc
+override CFLAGS +=-pedantic -Wall -Wextra -DROUNDS=100000000 -O0 -Wno-long-long
+
+program_NAME := jitterentropy-kernel-lfsrtime
+#program_C_SRCS := $(wildcard *.c)
+program_C_SRCS := jitterentropy-lfsrtime.c
+program_C_OBJS := ${program_C_SRCS:.c=.o}
+program_OBJS := $(program_C_OBJS)
+
+program_INCLUDE_DIRS :=
+program_LIBRARY_DIRS :=
+program_LIBRARIES := rt
+
+CPPFLAGS += $(foreach includedir,$(program_INCLUDE_DIRS),-I$(includedir))
+LDFLAGS += $(foreach librarydir,$(program_LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS += $(foreach library,$(program_LIBRARIES),-l$(library))
+
+.PHONY: all clean distclean
+
+all: $(program_NAME)
+
+$(program_NAME): $(program_OBJS)
+	$(CC) $(program_OBJS) -o $(program_NAME) $(LDFLAGS)
+
+clean:
+	@- $(RM) $(program_NAME)
+	@- $(RM) $(program_OBJS)
+
+distclean: clean
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/attic/README.md b/tests/raw-entropy/recording_runtime_kernelspace/attic/README.md
new file mode 100644
index 00000000000..f8f0731c7a7
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/attic/README.md
@@ -0,0 +1,68 @@
+# Jitter RNG Kernel Space SP800-90B Data Collector
+
+This tool collects the raw data used for SP800-90B analysis. I.e. the collected
+raw entropy data is obtained before any post processing.
+
+The collected data is simply the execution time of the functions
+jent_memaccess and jent_lfsrtime which both are the heart of the Jitter RNG.
+The reader should understand that additional functions in the Jitter RNG
+contribute to the entropy. However, this collection tool disregards them
+which implies that the analysis tool already applies a worst case analysis.
+
+## Test Implementations
+
+The following test implementations are available:
+
+- `Makefile.foldtime`: This tool is used for Linux kernels <= 5.1
+
+- `Makefile.lfsrtime`: This tools is used for Linux kernel > 5.1
+
+## Getting Started
+
+When standard testing shall be performed, the collection of raw entropy is
+performed with the script `invoke_testing.sh`.
+
+Before executing the script, the following files from the used Jitter RNG
+noise source shall be copied into this directory:
+
+	* crypto/jitterentropy.c
+
+The results are stored in `../results-measurements` which then needs to be
+processed with the `validation` and `validation-restart` logic.
+
+Please see the caveats for obtaining Jitter RNG output below.
+
+## Obtain Raw Entropy
+
+To use the data collection tool, follow these steps:
+
+1. Copy the file crypto/jitterentropy.c from the kernel code into this
+   directory.
+
+2. Compile the code with the available Makefile
+
+3. Execute the test and collect the output
+
+	`./jitterentropy-kernel-lfsrtime > ../validation/jent-raw-noise.data`
+
+or
+
+	`./jitterentropy-kernel-foldtime > ../validation/jent-raw-noise.data`
+
+4. Analyze the output with the code in the validation directory
+
+# Obtain Jitter RNG Output
+
+To generate Jitter RNG output, the Linux kernel AF_ALG interface can be used.
+This implies that the kcapi-rng tool from [1] must be present.
+
+The following invocation provides the Jitter RNG output for further analysis:
+
+	`kcapi-rng -n "jitterentropy_rng" -b <NUMBER_OF_BYTES>`
+
+Analyze the output with the code in the validation directory.
+
+[1] https://www.chronox.de/libkcapi.html
+
+# Author
+Stephan Mueller <smueller@chronox.de>
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/attic/invoke_testing.sh b/tests/raw-entropy/recording_runtime_kernelspace/attic/invoke_testing.sh
new file mode 100755
index 00000000000..7c6952ca421
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/attic/invoke_testing.sh
@@ -0,0 +1,78 @@
+#!/bin/bash
+
+# Directory where to store the measurements
+OUTDIR="../results-measurements"
+
+# Maximum number of entries to be extracted from the original file
+NUM_EVENTS=1000000
+
+# Number of restart tests
+NUM_EVENTS_RESTART=1000
+NUM_RESTART=1000
+
+NONIID_RESTART_DATA="jent-raw-noise-restart"
+NONIID_DATA="jent-raw-noise"
+IID_DATA="jent-conditioned.data"
+
+initialization()
+{
+	if [ ! -d $OUTDIR ]
+	then
+		mkdir $OUTDIR
+		if [ $? -ne 0 ]
+		then
+			echo "Creation of $OUTDIR failed"
+			exit 1
+		fi
+	fi
+
+	trap "make -s -f Makefile.lfsrtime clean; exit" 0 1 2 3 15
+}
+
+lfsroutput()
+{
+	echo "Obtaining $NUM_EVENTS blocks of output from Jitter RNG"
+
+	local kcapi="/usr/bin/kcapi-rng"
+
+	if [ ! -x "${kcapi}" ]
+	then
+		kcapi="/usr/local/bin/kcapi-rng"
+	fi
+
+	if [ ! -x "${kcapi}" ]
+	then
+		echo "Application kcapi-rng does not exist - this is needed to obtain the LFSR output data on the current system"
+		return
+	fi
+
+	local bytes=$(($NUM_EVENTS*8))
+	${kcapi} -n "jitterentropy_rng" -b $bytes > $OUTDIR/$IID_DATA
+}
+
+raw_entropy_restart()
+{
+	echo "Obtaining $NUM_RESTART raw entropy measurement with $NUM_EVENTS_RESTART restarts from Jitter RNG"
+
+	make -s -f Makefile.lfsrtime
+
+	./jitterentropy-kernel-lfsrtime $NUM_EVENTS_RESTART $NUM_RESTART $OUTDIR/$NONIID_RESTART_DATA
+
+	make -s -f Makefile.lfsrtime clean
+}
+
+raw_entropy()
+{
+	echo "Obtaining $NUM_EVENTS raw entropy measurement from Jitter RNG"
+
+	make -s -f Makefile.lfsrtime
+
+	./jitterentropy-kernel-lfsrtime $NUM_EVENTS 1 $OUTDIR/$NONIID_DATA
+
+	make -s -f Makefile.lfsrtime clean
+}
+
+initialization
+lfsroutput
+raw_entropy
+raw_entropy_restart
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/attic/jitterentropy-foldtime.c b/tests/raw-entropy/recording_runtime_kernelspace/attic/jitterentropy-foldtime.c
new file mode 100644
index 00000000000..745d36bcfd2
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/attic/jitterentropy-foldtime.c
@@ -0,0 +1,203 @@
+/*
+ * Copyright (C) 2019 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include <stdint.h>
+#include <stdio.h>
+#include <unistd.h>
+#include <string.h>
+#include <stdlib.h>
+#include <time.h>
+
+#ifdef __MACH__
+#include <assert.h>
+#include <CoreServices/CoreServices.h>
+#include <mach/mach.h>
+#include <mach/mach_time.h>
+#include <unistd.h>
+#endif
+
+#undef NULL
+typedef unsigned long long __u64;
+
+/***************************************************************************
+ * Link code for user space
+ ***************************************************************************/
+__u64 jent_rol64(__u64 word, unsigned int shift)
+{
+	return (word << shift) | (word >> (64 - shift));
+}
+
+void *jent_zalloc(unsigned int len)
+{
+	return calloc(1, len);
+}
+
+void jent_zfree(void *ptr)
+{
+	free(ptr);
+}
+
+int jent_fips_enabled(void)
+{
+	return 1;
+}
+
+void jent_panic(char *s)
+{
+	printf("%s", s);
+	exit(1);
+}
+
+void jent_memcpy(void *dest, const void *src, unsigned int n)
+{
+	memcpy(dest, src, n);
+}
+
+/* taken from Linux kernel */
+#ifdef X86_64
+#define DECLARE_ARGS(val, low, high)    unsigned low, high
+#define EAX_EDX_VAL(val, low, high)     ((low) | ((__u64)(high) << 32))
+#define EAX_EDX_RET(val, low, high)     "=a" (low), "=d" (high)
+#else
+#define DECLARE_ARGS(val, low, high)    unsigned long long val
+#define EAX_EDX_VAL(val, low, high)     (val)
+#define EAX_EDX_RET(val, low, high)     "=A" (val)
+#endif
+
+/*
+ * Obtain a high-resolution time stamp value. The time stamp is used to measure
+ * the execution time of a given code path and its variations. Hence, the time
+ * stamp must have a sufficiently high resolution.
+ *
+ * Note, if the function returns zero because a given architecture does not
+ * implement a high-resolution time stamp, the RNG code's runtime test
+ * will detect it and will not produce output.
+ */
+void jent_get_nstime(__u64 *out)
+{
+	/* OSX does not have clock_gettime -- taken from
+	 * http://developer.apple.com/library/mac/qa/qa1398/_index.html */
+#ifdef __MACH__
+	*out = mach_absolute_time();
+
+#elif _AIX
+	/* clock_gettime() on AIX returns a timer value that increments in
+	 * steps of 1000
+	 */
+	uint64_t tmp = 0;
+	timebasestruct_t aixtime;
+	read_real_time(&aixtime, TIMEBASE_SZ);
+	tmp = aixtime.tb_high;
+	tmp = tmp << 32;
+	tmp = tmp | aixtime.tb_low;
+	*out = tmp;
+
+#elif (defined(__i386__) || defined(__x86_64__))
+	DECLARE_ARGS(val, low, high);
+	__asm__ __volatile__("rdtsc" : EAX_EDX_RET(val, low, high));
+	*out = EAX_EDX_VAL(val, low, high);
+
+#else
+	/* we could use CLOCK_MONOTONIC(_RAW), but with CLOCK_REALTIME
+	 * we get some nice extra entropy once in a while from the NTP actions
+	 * that we want to use as well... though, we do not rely on that
+	 * extra little entropy */
+	uint64_t tmp = 0;
+	struct timespec time;
+	if (clock_gettime(CLOCK_REALTIME, &time) == 0)
+	{
+		tmp = time.tv_sec;
+		tmp = tmp << 32;
+		tmp = tmp | time.tv_nsec;
+	}
+	*out = tmp;
+#endif
+}
+
+/***************************************************************************
+ * Include Jitter RNG code
+ ***************************************************************************/
+
+#include "jitterentropy.c"
+
+/***************************************************************************
+ * Statistical test logic not compiled for regular operation
+ ***************************************************************************/
+/*
+ * Statistical test: return the time duration for the folding operation. If min
+ * is set, perform the given number of LFSR ops. Otherwise, allow the
+ * loop count shuffling to define the number of LFSR ops.
+ */
+static
+uint64_t jent_fold_var_stat(struct rand_data *ec, unsigned int min)
+{
+	__u64 time = 0;
+	__u64 time2 = 0;
+	__u64 data = 0;
+
+	jent_get_nstime(&time);
+	jent_memaccess(ec, min);
+	jent_fold_time(ec, time, &data, min);
+	jent_get_nstime(&time2);
+	return ((time2 - time));
+}
+
+int main(int argc, char *argv[])
+{
+	(void)argc;
+	(void)argv;
+#ifdef ROUNDS
+	size_t size = 0;
+	struct rand_data *ec;
+
+	ec = jent_entropy_collector_alloc(0, 0);
+	if(!ec)
+		return 1;
+
+	while(size < ROUNDS)
+#else
+	while(1)
+#endif
+	{
+		uint64_t duration = 0;
+		uint64_t duration_min = 0;
+		/* When enabling the for loops, you effectively get a cache
+		 * and TLB flush -- but tests show that flushing the cache
+		 * does not change the results, considering that you want to
+		 * remove the outliers from the dataset before processing it
+		 * as you do not want to have measurements based interferred
+		 * by interrupts, etc.
+		 */
+/*		int i = 0;
+		for(i=0; i<1000; i++) */
+/*		mb(); */
+			duration = jent_fold_var_stat(ec, 0);
+/*		mb(); */
+/*		for(i=0; i<1000; i++) */
+			duration_min = jent_fold_var_stat(ec, 1);
+/*		mb(); */
+		printf("%lu %lu\n", duration, duration_min);
+#ifdef ROUNDS
+		size++;
+#endif
+	}
+
+	return 0;
+}
+
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/attic/jitterentropy-lfsrtime.c b/tests/raw-entropy/recording_runtime_kernelspace/attic/jitterentropy-lfsrtime.c
new file mode 100644
index 00000000000..0f4d115110f
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/attic/jitterentropy-lfsrtime.c
@@ -0,0 +1,232 @@
+/*
+ * Copyright (C) 2019 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include <stdint.h>
+#include <stdio.h>
+#include <unistd.h>
+#include <string.h>
+#include <stdlib.h>
+#include <time.h>
+#include <limits.h>
+
+#ifdef __MACH__
+#include <assert.h>
+#include <CoreServices/CoreServices.h>
+#include <mach/mach.h>
+#include <mach/mach_time.h>
+#include <unistd.h>
+#endif
+
+#undef NULL
+typedef unsigned long long __u64;
+
+/***************************************************************************
+ * Link code for user space
+ ***************************************************************************/
+
+void *jent_zalloc(unsigned int len)
+{
+	return calloc(1, len);
+}
+
+void jent_zfree(void *ptr)
+{
+	free(ptr);
+}
+
+int jent_fips_enabled(void)
+{
+	/* Enable full SP800-90B health test handling */
+	return 1;
+}
+
+void jent_panic(char *s)
+{
+	printf("%s", s);
+	exit(1);
+}
+
+void jent_memcpy(void *dest, const void *src, unsigned int n)
+{
+	memcpy(dest, src, n);
+}
+
+/* taken from Linux kernel */
+#ifdef X86_64
+#define DECLARE_ARGS(val, low, high)    unsigned low, high
+#define EAX_EDX_VAL(val, low, high)     ((low) | ((__u64)(high) << 32))
+#define EAX_EDX_RET(val, low, high)     "=a" (low), "=d" (high)
+#else
+#define DECLARE_ARGS(val, low, high)    unsigned long long val
+#define EAX_EDX_VAL(val, low, high)     (val)
+#define EAX_EDX_RET(val, low, high)     "=A" (val)
+#endif
+
+/*
+ * Obtain a high-resolution time stamp value. The time stamp is used to measure
+ * the execution time of a given code path and its variations. Hence, the time
+ * stamp must have a sufficiently high resolution.
+ *
+ * Note, if the function returns zero because a given architecture does not
+ * implement a high-resolution time stamp, the RNG code's runtime test
+ * will detect it and will not produce output.
+ */
+void jent_get_nstime(__u64 *out)
+{
+	/* OSX does not have clock_gettime -- taken from
+	 * http://developer.apple.com/library/mac/qa/qa1398/_index.html */
+#ifdef __MACH__
+	*out = mach_absolute_time();
+
+#elif _AIX
+	/* clock_gettime() on AIX returns a timer value that increments in
+	 * steps of 1000
+	 */
+	uint64_t tmp = 0;
+	timebasestruct_t aixtime;
+	read_real_time(&aixtime, TIMEBASE_SZ);
+	tmp = aixtime.tb_high;
+	tmp = tmp << 32;
+	tmp = tmp | aixtime.tb_low;
+	*out = tmp;
+
+#elif (defined(__i386__) || defined(__x86_64__))
+	DECLARE_ARGS(val, low, high);
+	__asm__ __volatile__("rdtsc" : EAX_EDX_RET(val, low, high));
+	*out = EAX_EDX_VAL(val, low, high);
+
+#else
+	/* we could use CLOCK_MONOTONIC(_RAW), but with CLOCK_REALTIME
+	 * we get some nice extra entropy once in a while from the NTP actions
+	 * that we want to use as well... though, we do not rely on that
+	 * extra little entropy */
+	uint64_t tmp = 0;
+	struct timespec time;
+	if (clock_gettime(CLOCK_REALTIME, &time) == 0)
+	{
+		tmp = time.tv_sec;
+		tmp = tmp << 32;
+		tmp = tmp | time.tv_nsec;
+	}
+	*out = tmp;
+#endif
+}
+
+/***************************************************************************
+ * Include Jitter RNG code
+ ***************************************************************************/
+
+#include "jitterentropy.c"
+
+/***************************************************************************
+ * Statistical test logic not compiled for regular operation
+ ***************************************************************************/
+/*
+ * Statistical test: return the time duration for the folding operation. If min
+ * is set, perform the given number of LFSR ops. Otherwise, allow the
+ * loop count shuffling to define the number of LFSR ops.
+ */
+static
+uint64_t jent_lfsr_var_stat(struct rand_data *ec, unsigned int min)
+{
+	__u64 time = 0;
+	__u64 time2 = 0;
+
+	jent_get_nstime(&time);
+	jent_memaccess(ec, min);
+	jent_lfsr_time(ec, time, min, 0);
+	jent_get_nstime(&time2);
+	return ((time2 - time));
+}
+
+static int jent_one_test(const char *pathname, unsigned long rounds)
+{
+	unsigned long size = 0;
+	struct rand_data *ec;
+	FILE *out = NULL;
+	int ret = 0;
+
+	printf("Processing %s\n", pathname);
+
+	out = fopen(pathname, "w");
+	if (!out) {
+		ret = 1;
+		goto out;
+	}
+
+	ec = jent_entropy_collector_alloc(0, 0);
+	if(!ec) {
+		ret = 1;
+		goto out;
+	}
+
+	for (size = 0; size < rounds; size++) {
+		uint64_t duration = 0;
+		uint64_t duration_min = 0;
+
+		duration = jent_lfsr_var_stat(ec, 0);
+		duration_min = jent_lfsr_var_stat(ec, 1);
+		fprintf(out, "%lu %lu\n", duration, duration_min);
+	}
+
+out:
+	if (out)
+		fclose(out);
+
+	return ret;
+}
+
+/*
+ * Invoke the application with
+ *	argv[1]: number of raw entropy measurements to be obtained for one
+ *		 entropy collector instance.
+ *	argv[2]: number of test repetitions with a new entropy estimator
+ *		 allocated for each round - this satisfies the restart tests
+ *		 defined in SP800-90B section 3.1.4.3 and FIPS IG 7.18.
+ *	argv[3]: File name of the output data
+ */
+int main(int argc, char * argv[])
+{
+	unsigned long i, rounds, repeats;
+	int ret;
+	char pathname[4096];
+
+	if (argc != 4) {
+		printf("%s <rounds per repeat> <number of repeats> <filename>\n", argv[0]);
+		return 1;
+	}
+
+	rounds = strtoul(argv[1], NULL, 10);
+	if (rounds >= UINT_MAX)
+		return 1;
+
+	repeats = strtoul(argv[2], NULL, 10);
+	if (repeats >= UINT_MAX)
+		return 1;
+
+	for (i = 1; i <= repeats; i++) {
+		snprintf(pathname, sizeof(pathname), "%s-%.4lu.data", argv[3],
+			 i);
+		ret = jent_one_test(pathname, rounds);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
diff --git a/tests/raw-entropy/recording_runtime_kernelspace/getrawentropy.c b/tests/raw-entropy/recording_runtime_kernelspace/getrawentropy.c
new file mode 100644
index 00000000000..a59a20b68ce
--- /dev/null
+++ b/tests/raw-entropy/recording_runtime_kernelspace/getrawentropy.c
@@ -0,0 +1,173 @@
+/*
+ * Copyright (C) 2019 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+/*
+ * Compile:
+ * gcc -Wall -pedantic -Wextra -o getrawentropy getrawentropy.c
+ */
+
+#include <sys/types.h>
+#include <sys/stat.h>
+
+#include <errno.h>
+#include <getopt.h>
+#include <inttypes.h>
+#include <limits.h>
+#include <stdio.h>
+#include <stdint.h>
+#include <string.h>
+#include <stdlib.h>
+#include <fcntl.h>
+#include <unistd.h>
+
+#define RAWENTROPY_SAMPLES	1000
+#define DEBUGFS_INTERFACE	"/sys/kernel/debug/jitterentropy_testing/jent_raw_hires"
+
+/*
+ * Starting with Linux kernel version 6.13, the data size changed from u32 to
+ * u64 (see crypto/jitterentropy-testing.c:jent_testing_rb). Therefore, starting
+ * from this kernel onwards, this tool MUST be compiled with -DRAW_DATATYPE_U64.
+ */
+#ifdef RAW_DATATYPE_U64
+
+#define DATASIZE		sizeof(uint64_t)
+#define PR_DATATYPE		PRIu64
+typedef uint64_t		lrngval_t;
+
+#else /* RAW_DATATYPE_U64 */
+
+#define DATASIZE		sizeof(uint32_t)
+#define PR_DATATYPE		PRIu32
+typedef uint32_t		lrngval_t;
+
+#endif /* RAW_DATATYPE_U64 */
+
+struct opts {
+	size_t samples;
+	char *debugfs_file;
+};
+
+static int getrawentropy(struct opts *opts)
+{
+#define BUFFER_SIZE		(RAWENTROPY_SAMPLES * DATASIZE)
+	uint32_t requested = opts->samples * DATASIZE;
+	lrngval_t leftover;
+	uint8_t leftover_present = 0;
+	uint8_t *buffer_p, buffer[BUFFER_SIZE];
+	ssize_t ret;
+	int fd = -1;
+
+	fd = open(opts->debugfs_file, O_RDONLY);
+	if (fd < 0)
+		return errno;
+
+	while (requested) {
+		unsigned int i;
+		unsigned int gather = ((BUFFER_SIZE > (requested + DATASIZE)) ?
+				       (requested + DATASIZE) : BUFFER_SIZE);
+
+		buffer_p = buffer;
+
+		ret = read(fd, buffer_p, gather);
+		if (ret < 0) {
+			ret = -errno;
+			goto out;
+		}
+
+		for (i = 0; i < ret / (DATASIZE); i++) {
+			lrngval_t val;
+
+			memcpy(&val, buffer_p, DATASIZE);
+
+			if (leftover_present) {
+				printf("%"PR_DATATYPE"\n", val - leftover);
+
+				leftover = val;
+
+				requested -= DATASIZE;
+
+				if (requested == 0)
+					break;
+			} else {
+				leftover = val;
+				leftover_present = 1;
+			}
+
+			buffer_p += DATASIZE;
+		}
+	}
+
+	ret = 0;
+
+out:
+	if (fd >= 0)
+		close(fd);
+
+	return (int)ret;
+}
+
+int main(int argc, char *argv[])
+{
+	struct opts opts;
+	int c = 0;
+
+	opts.samples = RAWENTROPY_SAMPLES;
+	opts.debugfs_file = DEBUGFS_INTERFACE;
+
+	while (1)
+	{
+		int opt_index = 0;
+		static struct option options[] =
+		{
+			{"samples", 		required_argument,	0, 's'},
+			{"debugfs-file", 	required_argument,	0, 'f'},
+			{0, 0, 0, 0}
+		};
+		c = getopt_long(argc, argv, "f:s:", options, &opt_index);
+		if (c == -1)
+			break;
+		switch (c) {
+		case 0:
+			switch (opt_index) {
+			case 0:
+				opts.samples = strtoul(optarg, NULL, 10);
+				if (opts.samples == ULONG_MAX)
+					return -EINVAL;
+				break;
+			case 1:
+				opts.debugfs_file = optarg;
+				break;
+			}
+			break;
+
+		case 's':
+			opts.samples = strtoul(optarg, NULL, 10);
+			if (opts.samples == ULONG_MAX)
+				return -EINVAL;
+			break;
+		case 'f':
+			opts.debugfs_file = optarg;
+			break;
+		default:
+			return -EINVAL;
+		}
+	}
+
+	return getrawentropy(&opts);
+}
diff --git a/tests/raw-entropy/recording_userspace/CMakeLists.txt b/tests/raw-entropy/recording_userspace/CMakeLists.txt
new file mode 100644
index 00000000000..598741a5093
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/CMakeLists.txt
@@ -0,0 +1,29 @@
+cmake_minimum_required(VERSION 3.14)
+
+project(jitterentropy C)
+set(CMAKE_C_STANDARD 11)
+
+find_library(MATH_LIBRARY m)
+
+function(testprogram name)
+    add_executable(${name} ${name}.c)
+    target_link_libraries(${name} ${PROJECT_NAME})
+    if(MATH_LIBRARY)
+        target_link_libraries(${name} ${MATH_LIBRARY})
+    endif()
+    if(MINGW AND INTERNAL_TIMER)
+        target_link_libraries(${name} "pthread")
+    endif()
+    target_link_directories(${name} PUBLIC
+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/../../../build>)
+    target_include_directories(${name} PUBLIC
+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/../../..>
+        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/../../../src>)
+    target_compile_options(${name} PRIVATE ${JITTER_C_FLAGS})
+    include(GNUInstallDirs)
+    install(TARGETS ${name})
+endfunction()
+
+testprogram(jitterentropy-hashtime)
+testprogram(jitterentropy-osr)
+testprogram(jitterentropy-rng)
diff --git a/tests/raw-entropy/recording_userspace/LICENSE b/tests/raw-entropy/recording_userspace/LICENSE
new file mode 100644
index 00000000000..0ea5b12ab9f
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/LICENSE
@@ -0,0 +1,33 @@
+Copyright (C) 2016 - 2026, Stephan Mueller <smueller@chronox.de>
+
+Redistribution and use in source and binary forms, with or without
+modification, are permitted provided that the following conditions
+are met:
+1. Redistributions of source code must retain the above copyright
+   notice, and the entire permission notice in its entirety,
+   including the disclaimer of warranties.
+2. Redistributions in binary form must reproduce the above copyright
+   notice, this list of conditions and the following disclaimer in the
+   documentation and/or other materials provided with the distribution.
+3. The name of the author may not be used to endorse or promote
+   products derived from this software without specific prior
+   written permission.
+
+ALTERNATIVELY, this product may be distributed under the terms of
+the GNU General Public License, in which case the provisions of the GPL2
+are required INSTEAD OF the above restrictions.  (This clause is
+necessary due to a potential bad interaction between the GPL and
+the restrictions contained in a BSD-style copyright.)
+
+THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+DAMAGE.
diff --git a/tests/raw-entropy/recording_userspace/LICENSE.bsd b/tests/raw-entropy/recording_userspace/LICENSE.bsd
new file mode 100644
index 00000000000..8a704271906
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/LICENSE.bsd
@@ -0,0 +1,26 @@
+Redistribution and use in source and binary forms, with or without
+modification, are permitted provided that the following conditions are met:
+
+    1. Redistributions of source code must retain the above copyright
+       notice, this list of conditions and the following disclaimer.
+
+    2. Redistributions in binary form must reproduce the above
+       copyright notice, this list of conditions and the following
+       disclaimer in the documentation and/or other materials provided
+       with the distribution.
+
+    3. The name of the author may not be used to endorse or promote
+       products derived from this software without specific prior
+       written permission.
+
+THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR
+IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED
+WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
+DISCLAIMED. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT,
+INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
+(INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
+SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
+HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT,
+STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING
+IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
+POSSIBILITY OF SUCH DAMAGE.
diff --git a/tests/raw-entropy/recording_userspace/LICENSE.gplv2 b/tests/raw-entropy/recording_userspace/LICENSE.gplv2
new file mode 100644
index 00000000000..3912109b5cd
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/LICENSE.gplv2
@@ -0,0 +1,340 @@
+		    GNU GENERAL PUBLIC LICENSE
+		       Version 2, June 1991
+
+ Copyright (C) 1989, 1991 Free Software Foundation, Inc.
+                       51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ Everyone is permitted to copy and distribute verbatim copies
+ of this license document, but changing it is not allowed.
+
+			    Preamble
+
+  The licenses for most software are designed to take away your
+freedom to share and change it.  By contrast, the GNU General Public
+License is intended to guarantee your freedom to share and change free
+software--to make sure the software is free for all its users.  This
+General Public License applies to most of the Free Software
+Foundation's software and to any other program whose authors commit to
+using it.  (Some other Free Software Foundation software is covered by
+the GNU Library General Public License instead.)  You can apply it to
+your programs, too.
+
+  When we speak of free software, we are referring to freedom, not
+price.  Our General Public Licenses are designed to make sure that you
+have the freedom to distribute copies of free software (and charge for
+this service if you wish), that you receive source code or can get it
+if you want it, that you can change the software or use pieces of it
+in new free programs; and that you know you can do these things.
+
+  To protect your rights, we need to make restrictions that forbid
+anyone to deny you these rights or to ask you to surrender the rights.
+These restrictions translate to certain responsibilities for you if you
+distribute copies of the software, or if you modify it.
+
+  For example, if you distribute copies of such a program, whether
+gratis or for a fee, you must give the recipients all the rights that
+you have.  You must make sure that they, too, receive or can get the
+source code.  And you must show them these terms so they know their
+rights.
+
+  We protect your rights with two steps: (1) copyright the software, and
+(2) offer you this license which gives you legal permission to copy,
+distribute and/or modify the software.
+
+  Also, for each author's protection and ours, we want to make certain
+that everyone understands that there is no warranty for this free
+software.  If the software is modified by someone else and passed on, we
+want its recipients to know that what they have is not the original, so
+that any problems introduced by others will not reflect on the original
+authors' reputations.
+
+  Finally, any free program is threatened constantly by software
+patents.  We wish to avoid the danger that redistributors of a free
+program will individually obtain patent licenses, in effect making the
+program proprietary.  To prevent this, we have made it clear that any
+patent must be licensed for everyone's free use or not licensed at all.
+
+  The precise terms and conditions for copying, distribution and
+modification follow.
+
+		    GNU GENERAL PUBLIC LICENSE
+   TERMS AND CONDITIONS FOR COPYING, DISTRIBUTION AND MODIFICATION
+
+  0. This License applies to any program or other work which contains
+a notice placed by the copyright holder saying it may be distributed
+under the terms of this General Public License.  The "Program", below,
+refers to any such program or work, and a "work based on the Program"
+means either the Program or any derivative work under copyright law:
+that is to say, a work containing the Program or a portion of it,
+either verbatim or with modifications and/or translated into another
+language.  (Hereinafter, translation is included without limitation in
+the term "modification".)  Each licensee is addressed as "you".
+
+Activities other than copying, distribution and modification are not
+covered by this License; they are outside its scope.  The act of
+running the Program is not restricted, and the output from the Program
+is covered only if its contents constitute a work based on the
+Program (independent of having been made by running the Program).
+Whether that is true depends on what the Program does.
+
+  1. You may copy and distribute verbatim copies of the Program's
+source code as you receive it, in any medium, provided that you
+conspicuously and appropriately publish on each copy an appropriate
+copyright notice and disclaimer of warranty; keep intact all the
+notices that refer to this License and to the absence of any warranty;
+and give any other recipients of the Program a copy of this License
+along with the Program.
+
+You may charge a fee for the physical act of transferring a copy, and
+you may at your option offer warranty protection in exchange for a fee.
+
+  2. You may modify your copy or copies of the Program or any portion
+of it, thus forming a work based on the Program, and copy and
+distribute such modifications or work under the terms of Section 1
+above, provided that you also meet all of these conditions:
+
+    a) You must cause the modified files to carry prominent notices
+    stating that you changed the files and the date of any change.
+
+    b) You must cause any work that you distribute or publish, that in
+    whole or in part contains or is derived from the Program or any
+    part thereof, to be licensed as a whole at no charge to all third
+    parties under the terms of this License.
+
+    c) If the modified program normally reads commands interactively
+    when run, you must cause it, when started running for such
+    interactive use in the most ordinary way, to print or display an
+    announcement including an appropriate copyright notice and a
+    notice that there is no warranty (or else, saying that you provide
+    a warranty) and that users may redistribute the program under
+    these conditions, and telling the user how to view a copy of this
+    License.  (Exception: if the Program itself is interactive but
+    does not normally print such an announcement, your work based on
+    the Program is not required to print an announcement.)
+
+These requirements apply to the modified work as a whole.  If
+identifiable sections of that work are not derived from the Program,
+and can be reasonably considered independent and separate works in
+themselves, then this License, and its terms, do not apply to those
+sections when you distribute them as separate works.  But when you
+distribute the same sections as part of a whole which is a work based
+on the Program, the distribution of the whole must be on the terms of
+this License, whose permissions for other licensees extend to the
+entire whole, and thus to each and every part regardless of who wrote it.
+
+Thus, it is not the intent of this section to claim rights or contest
+your rights to work written entirely by you; rather, the intent is to
+exercise the right to control the distribution of derivative or
+collective works based on the Program.
+
+In addition, mere aggregation of another work not based on the Program
+with the Program (or with a work based on the Program) on a volume of
+a storage or distribution medium does not bring the other work under
+the scope of this License.
+
+  3. You may copy and distribute the Program (or a work based on it,
+under Section 2) in object code or executable form under the terms of
+Sections 1 and 2 above provided that you also do one of the following:
+
+    a) Accompany it with the complete corresponding machine-readable
+    source code, which must be distributed under the terms of Sections
+    1 and 2 above on a medium customarily used for software interchange; or,
+
+    b) Accompany it with a written offer, valid for at least three
+    years, to give any third party, for a charge no more than your
+    cost of physically performing source distribution, a complete
+    machine-readable copy of the corresponding source code, to be
+    distributed under the terms of Sections 1 and 2 above on a medium
+    customarily used for software interchange; or,
+
+    c) Accompany it with the information you received as to the offer
+    to distribute corresponding source code.  (This alternative is
+    allowed only for noncommercial distribution and only if you
+    received the program in object code or executable form with such
+    an offer, in accord with Subsection b above.)
+
+The source code for a work means the preferred form of the work for
+making modifications to it.  For an executable work, complete source
+code means all the source code for all modules it contains, plus any
+associated interface definition files, plus the scripts used to
+control compilation and installation of the executable.  However, as a
+special exception, the source code distributed need not include
+anything that is normally distributed (in either source or binary
+form) with the major components (compiler, kernel, and so on) of the
+operating system on which the executable runs, unless that component
+itself accompanies the executable.
+
+If distribution of executable or object code is made by offering
+access to copy from a designated place, then offering equivalent
+access to copy the source code from the same place counts as
+distribution of the source code, even though third parties are not
+compelled to copy the source along with the object code.
+
+  4. You may not copy, modify, sublicense, or distribute the Program
+except as expressly provided under this License.  Any attempt
+otherwise to copy, modify, sublicense or distribute the Program is
+void, and will automatically terminate your rights under this License.
+However, parties who have received copies, or rights, from you under
+this License will not have their licenses terminated so long as such
+parties remain in full compliance.
+
+  5. You are not required to accept this License, since you have not
+signed it.  However, nothing else grants you permission to modify or
+distribute the Program or its derivative works.  These actions are
+prohibited by law if you do not accept this License.  Therefore, by
+modifying or distributing the Program (or any work based on the
+Program), you indicate your acceptance of this License to do so, and
+all its terms and conditions for copying, distributing or modifying
+the Program or works based on it.
+
+  6. Each time you redistribute the Program (or any work based on the
+Program), the recipient automatically receives a license from the
+original licensor to copy, distribute or modify the Program subject to
+these terms and conditions.  You may not impose any further
+restrictions on the recipients' exercise of the rights granted herein.
+You are not responsible for enforcing compliance by third parties to
+this License.
+
+  7. If, as a consequence of a court judgment or allegation of patent
+infringement or for any other reason (not limited to patent issues),
+conditions are imposed on you (whether by court order, agreement or
+otherwise) that contradict the conditions of this License, they do not
+excuse you from the conditions of this License.  If you cannot
+distribute so as to satisfy simultaneously your obligations under this
+License and any other pertinent obligations, then as a consequence you
+may not distribute the Program at all.  For example, if a patent
+license would not permit royalty-free redistribution of the Program by
+all those who receive copies directly or indirectly through you, then
+the only way you could satisfy both it and this License would be to
+refrain entirely from distribution of the Program.
+
+If any portion of this section is held invalid or unenforceable under
+any particular circumstance, the balance of the section is intended to
+apply and the section as a whole is intended to apply in other
+circumstances.
+
+It is not the purpose of this section to induce you to infringe any
+patents or other property right claims or to contest validity of any
+such claims; this section has the sole purpose of protecting the
+integrity of the free software distribution system, which is
+implemented by public license practices.  Many people have made
+generous contributions to the wide range of software distributed
+through that system in reliance on consistent application of that
+system; it is up to the author/donor to decide if he or she is willing
+to distribute software through any other system and a licensee cannot
+impose that choice.
+
+This section is intended to make thoroughly clear what is believed to
+be a consequence of the rest of this License.
+
+  8. If the distribution and/or use of the Program is restricted in
+certain countries either by patents or by copyrighted interfaces, the
+original copyright holder who places the Program under this License
+may add an explicit geographical distribution limitation excluding
+those countries, so that distribution is permitted only in or among
+countries not thus excluded.  In such case, this License incorporates
+the limitation as if written in the body of this License.
+
+  9. The Free Software Foundation may publish revised and/or new versions
+of the General Public License from time to time.  Such new versions will
+be similar in spirit to the present version, but may differ in detail to
+address new problems or concerns.
+
+Each version is given a distinguishing version number.  If the Program
+specifies a version number of this License which applies to it and "any
+later version", you have the option of following the terms and conditions
+either of that version or of any later version published by the Free
+Software Foundation.  If the Program does not specify a version number of
+this License, you may choose any version ever published by the Free Software
+Foundation.
+
+  10. If you wish to incorporate parts of the Program into other free
+programs whose distribution conditions are different, write to the author
+to ask for permission.  For software which is copyrighted by the Free
+Software Foundation, write to the Free Software Foundation; we sometimes
+make exceptions for this.  Our decision will be guided by the two goals
+of preserving the free status of all derivatives of our free software and
+of promoting the sharing and reuse of software generally.
+
+			    NO WARRANTY
+
+  11. BECAUSE THE PROGRAM IS LICENSED FREE OF CHARGE, THERE IS NO WARRANTY
+FOR THE PROGRAM, TO THE EXTENT PERMITTED BY APPLICABLE LAW.  EXCEPT WHEN
+OTHERWISE STATED IN WRITING THE COPYRIGHT HOLDERS AND/OR OTHER PARTIES
+PROVIDE THE PROGRAM "AS IS" WITHOUT WARRANTY OF ANY KIND, EITHER EXPRESSED
+OR IMPLIED, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
+MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE.  THE ENTIRE RISK AS
+TO THE QUALITY AND PERFORMANCE OF THE PROGRAM IS WITH YOU.  SHOULD THE
+PROGRAM PROVE DEFECTIVE, YOU ASSUME THE COST OF ALL NECESSARY SERVICING,
+REPAIR OR CORRECTION.
+
+  12. IN NO EVENT UNLESS REQUIRED BY APPLICABLE LAW OR AGREED TO IN WRITING
+WILL ANY COPYRIGHT HOLDER, OR ANY OTHER PARTY WHO MAY MODIFY AND/OR
+REDISTRIBUTE THE PROGRAM AS PERMITTED ABOVE, BE LIABLE TO YOU FOR DAMAGES,
+INCLUDING ANY GENERAL, SPECIAL, INCIDENTAL OR CONSEQUENTIAL DAMAGES ARISING
+OUT OF THE USE OR INABILITY TO USE THE PROGRAM (INCLUDING BUT NOT LIMITED
+TO LOSS OF DATA OR DATA BEING RENDERED INACCURATE OR LOSSES SUSTAINED BY
+YOU OR THIRD PARTIES OR A FAILURE OF THE PROGRAM TO OPERATE WITH ANY OTHER
+PROGRAMS), EVEN IF SUCH HOLDER OR OTHER PARTY HAS BEEN ADVISED OF THE
+POSSIBILITY OF SUCH DAMAGES.
+
+		     END OF TERMS AND CONDITIONS
+
+	    How to Apply These Terms to Your New Programs
+
+  If you develop a new program, and you want it to be of the greatest
+possible use to the public, the best way to achieve this is to make it
+free software which everyone can redistribute and change under these terms.
+
+  To do so, attach the following notices to the program.  It is safest
+to attach them to the start of each source file to most effectively
+convey the exclusion of warranty; and each file should have at least
+the "copyright" line and a pointer to where the full notice is found.
+
+    <one line to give the program's name and a brief idea of what it does.>
+    Copyright (C) <year>  <name of author>
+
+    This program is free software; you can redistribute it and/or modify
+    it under the terms of the GNU General Public License as published by
+    the Free Software Foundation; either version 2 of the License, or
+    (at your option) any later version.
+
+    This program is distributed in the hope that it will be useful,
+    but WITHOUT ANY WARRANTY; without even the implied warranty of
+    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+    GNU General Public License for more details.
+
+    You should have received a copy of the GNU General Public License
+    along with this program; if not, write to the Free Software
+    Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+
+
+Also add information on how to contact you by electronic and paper mail.
+
+If the program is interactive, make it output a short notice like this
+when it starts in an interactive mode:
+
+    Gnomovision version 69, Copyright (C) year name of author
+    Gnomovision comes with ABSOLUTELY NO WARRANTY; for details type `show w'.
+    This is free software, and you are welcome to redistribute it
+    under certain conditions; type `show c' for details.
+
+The hypothetical commands `show w' and `show c' should show the appropriate
+parts of the General Public License.  Of course, the commands you use may
+be called something other than `show w' and `show c'; they could even be
+mouse-clicks or menu items--whatever suits your program.
+
+You should also get your employer (if you work as a programmer) or your
+school, if any, to sign a "copyright disclaimer" for the program, if
+necessary.  Here is a sample; alter the names:
+
+  Yoyodyne, Inc., hereby disclaims all copyright interest in the program
+  `Gnomovision' (which makes passes at compilers) written by James Hacker.
+
+  <signature of Ty Coon>, 1 April 1989
+  Ty Coon, President of Vice
+
+This General Public License does not permit incorporating your program into
+proprietary programs.  If your program is a subroutine library, you may
+consider it more useful to permit linking proprietary applications with the
+library.  If this is what you want to do, use the GNU Library General
+Public License instead of this License.
diff --git a/tests/raw-entropy/recording_userspace/Makefile.hashtime b/tests/raw-entropy/recording_userspace/Makefile.hashtime
new file mode 100644
index 00000000000..ae599ee284b
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/Makefile.hashtime
@@ -0,0 +1,58 @@
+# Compile Noise Source as user space application
+
+CC ?= gcc
+CFLAGS +=-Wextra -Wall -pedantic -fPIC -O0
+#Hardening
+CFLAGS +=-fwrapv --param ssp-buffer-size=4 -fvisibility=hidden -fPIE -Wcast-align -Wmissing-field-initializers -Wshadow -Wswitch-enum
+ifneq (Darwin,$(shell uname))
+LDFLAGS +=-Wl,-z,relro,-z,now
+endif
+
+# Enable internal timer support
+CFLAGS += -DJENT_CONF_ENABLE_INTERNAL_TIMER
+
+GCCVERSIONFORMAT := $(shell echo `$(CC) -dumpversion | sed 's/\./\n/g' | wc -l`)
+ifeq "$(GCCVERSIONFORMAT)" "3"
+  GCC_GTEQ_490 := $(shell expr `$(CC) -dumpversion | sed -e 's/\.\([0-9][0-9]\)/\1/g' -e 's/\.\([0-9]\)/0\1/g' -e 's/^[0-9]\{3,4\}$$/&00/'` \>= 40900)
+else
+  GCC_GTEQ_490 := $(shell expr `$(CC) -dumpfullversion | sed -e 's/\.\([0-9][0-9]\)/\1/g' -e 's/\.\([0-9]\)/0\1/g' -e 's/^[0-9]\{3,4\}$$/&00/'` \>= 40900)
+endif
+
+ifeq "$(GCC_GTEQ_490)" "1"
+  CFLAGS += -fstack-protector-strong
+else
+  CFLAGS += -fstack-protector-all
+endif
+
+JENT_DIR := jitterentropy
+
+program_NAME := jitterentropy-hashtime
+#program_C_SRCS := $(wildcard *.c) 
+program_C_SRCS := jitterentropy-hashtime.c
+program_C_OBJS := ${program_C_SRCS:.c=.o}
+program_OBJS := $(program_C_OBJS)
+
+program_INCLUDE_DIRS := $(JENT_DIR) $(JENT_DIR)/src
+program_LIBRARY_DIRS :=
+ifeq (Darwin,$(shell uname))
+program_LIBRARIES := pthread
+else
+program_LIBRARIES := rt pthread
+endif
+
+CPPFLAGS += $(foreach includedir,$(program_INCLUDE_DIRS),-I$(includedir))
+LDFLAGS += $(foreach librarydir,$(program_LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS += $(foreach library,$(program_LIBRARIES),-l$(library))
+
+.PHONY: all clean distclean
+
+all: $(program_NAME)
+
+$(program_NAME): $(program_OBJS)
+	$(CC) $(program_OBJS) -o $(program_NAME) $(LDFLAGS)
+
+clean:
+	@- $(RM) $(program_NAME)
+	@- $(RM) $(program_OBJS)
+
+distclean: clean
diff --git a/tests/raw-entropy/recording_userspace/Makefile.osr b/tests/raw-entropy/recording_userspace/Makefile.osr
new file mode 100644
index 00000000000..704af03dab8
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/Makefile.osr
@@ -0,0 +1,49 @@
+# Compile Noise Source as user space application
+
+CC ?= gcc
+CFLAGS +=-Wextra -Wall -pedantic -fPIC -O0 -DCONFIG_CRYPTO_CPU_JITTERENTROPY_SECURE_MEMORY
+#Hardening
+CFLAGS +=-fwrapv --param ssp-buffer-size=4
+LDFLAGS +=-Wl,-z,relro,-z,now -lm
+
+GCCVERSIONFORMAT := $(shell echo `$(CC) -dumpversion | sed 's/\./\n/g' | wc -l`)
+ifeq "$(GCCVERSIONFORMAT)" "3"
+  GCC_GTEQ_490 := $(shell expr `$(CC) -dumpversion | sed -e 's/\.\([0-9][0-9]\)/\1/g' -e 's/\.\([0-9]\)/0\1/g' -e 's/^[0-9]\{3,4\}$$/&00/'` \>= 40900)
+else
+  GCC_GTEQ_490 := $(shell expr `$(CC) -dumpfullversion | sed -e 's/\.\([0-9][0-9]\)/\1/g' -e 's/\.\([0-9]\)/0\1/g' -e 's/^[0-9]\{3,4\}$$/&00/'` \>= 40900)
+endif
+
+ifeq "$(GCC_GTEQ_490)" "1"
+  CFLAGS += -fstack-protector-strong
+else
+  CFLAGS += -fstack-protector-all
+endif
+
+JENT_DIR := jitterentropy
+JENT_SRCS := $(wildcard $(JENT_DIR)/src/*.c)
+
+NAME := jitterentropy-osr
+C_SRCS := $(JENT_SRCS) jitterentropy-osr.c
+C_OBJS := ${C_SRCS:.c=.o}
+OBJS := $(C_OBJS)
+
+INCLUDE_DIRS := $(JENT_DIR) $(JENT_DIR)/src
+LIBRARY_DIRS :=
+LIBRARIES := rt pthread
+
+CFLAGS += $(foreach includedir,$(INCLUDE_DIRS),-I$(includedir))
+LDFLAGS += $(foreach librarydir,$(LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS += $(foreach library,$(LIBRARIES),-l$(library))
+
+.PHONY: all clean distclean
+
+all: $(NAME)
+
+$(NAME): $(OBJS)
+	$(CC) $(OBJS) -o $(NAME) $(LDFLAGS)
+
+clean:
+	@- $(RM) $(NAME)
+	@- $(RM) $(OBJS)
+
+distclean: clean
diff --git a/tests/raw-entropy/recording_userspace/Makefile.rng b/tests/raw-entropy/recording_userspace/Makefile.rng
new file mode 100644
index 00000000000..ec21a1b07cb
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/Makefile.rng
@@ -0,0 +1,51 @@
+# Compile Noise Source as user space application
+
+CC ?= gcc
+CFLAGS +=-Wextra -Wall -pedantic -fPIC -O0 
+#Hardening
+CFLAGS +=-fwrapv --param ssp-buffer-size=4
+ifneq (Darwin,$(shell uname))
+LDFLAGS +=-Wl,-z,relro,-z,now
+endif
+
+GCCVERSIONFORMAT := $(shell echo `$(CC) -dumpversion | sed 's/\./\n/g' | wc -l`)
+ifeq "$(GCCVERSIONFORMAT)" "3"
+  GCC_GTEQ_490 := $(shell expr `$(CC) -dumpversion | sed -e 's/\.\([0-9][0-9]\)/\1/g' -e 's/\.\([0-9]\)/0\1/g' -e 's/^[0-9]\{3,4\}$$/&00/'` \>= 40900)
+else
+  GCC_GTEQ_490 := $(shell expr `$(CC) -dumpfullversion | sed -e 's/\.\([0-9][0-9]\)/\1/g' -e 's/\.\([0-9]\)/0\1/g' -e 's/^[0-9]\{3,4\}$$/&00/'` \>= 40900)
+endif
+
+ifeq "$(GCC_GTEQ_490)" "1"
+  CFLAGS += -fstack-protector-strong
+else
+  CFLAGS += -fstack-protector-all
+endif
+
+JENT_DIR := jitterentropy
+JENT_SRCS := $(wildcard $(JENT_DIR)/src/*.c)
+
+NAME := jitterentropy-rng
+C_SRCS := $(JENT_SRCS) jitterentropy-rng.c
+C_OBJS := ${C_SRCS:.c=.o}
+OBJS := $(C_OBJS)
+
+INCLUDE_DIRS := $(JENT_DIR) $(JENT_DIR)/src
+LIBRARY_DIRS :=
+LIBRARIES := rt pthread
+
+CFLAGS += $(foreach includedir,$(INCLUDE_DIRS),-I$(includedir))
+LDFLAGS += $(foreach librarydir,$(LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS += $(foreach library,$(LIBRARIES),-l$(library))
+
+.PHONY: all clean distclean
+
+all: $(NAME)
+
+$(NAME): $(OBJS)
+	$(CC) $(OBJS) -o $(NAME) $(LDFLAGS)
+
+clean:
+	@- $(RM) $(NAME)
+	@- $(RM) $(OBJS)
+
+distclean: clean
diff --git a/tests/raw-entropy/recording_userspace/README.md b/tests/raw-entropy/recording_userspace/README.md
new file mode 100644
index 00000000000..f5f6e84892c
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/README.md
@@ -0,0 +1,154 @@
+# Linux Entropy Recording and Validation
+
+The test provided here is split into two aspects: the recording of the raw
+entropy data and the validation of the data. Both aspects are implemented
+with the code in the respective directories.
+
+The idea is that you give the recording directory to the customer
+so that he obtains the data. Once you receive the data, you process it
+with the code in the validation directory.
+
+## Getting Started
+
+When standard testing shall be performed, the collection of raw entropy is
+performed with the script `invoke_testing.sh`.
+
+This test tool uses the Jitter RNG source code from the `src/` directory. If you
+need to test a different code tree, please pull the respective code.
+
+The results are stored in `../results-measurements` which then needs to be
+processed with the `validation-runtime` and `validation-restart` logic.
+
+For analyzing different aspects of the Jitter RNG, different flavors of the
+test script are provided as follows which all obtain the raw unconditioned
+noise data to be analyzed with the tool set given in `validation-runtime`:
+
+* `invoke_testing.sh`: This test tool invokes the default behavior of the
+  Jitter RNG. Its analysis tool is `validation-runtime/processdata.sh`
+  
+* `invoke_testing_fips.sh`: This test tool initializes the Jitter RNG with
+  `JENT_FIPS` to obtain the FIPS 140 behavior. Its analysis tool is
+  `validation-runtime/processdata.sh`
+  
+* `invoke_testing_ntg1.sh`: This test tool initializes the Jitter RNG with
+  `JENT_NTG1` to obtain the BSI NTG.1 behavior. Its analysis tool is `validation-runtime/processdata_ntg1.sh`
+  to obtain the entropy rate for each data stream. See [NTG.1 Recording] for
+  details.
+  
+* `invoke_testing_memloop.sh`: This test tool initializes the Jitter RNG with
+  `JENT_NTG1` to obtain the BSI NTG.1 behavior. Its analysis tool is
+  `validation-runtime/processdata_memloop.sh`. See [NTG.1 Raw Noise Sources] for
+  details.
+  
+* `invoke_testing_hashloop.sh`: This test tool initializes the Jitter RNG with
+  `JENT_NTG1` to obtain the BSI NTG.1 behavior. Its analysis tool is
+  `validation-runtime/processdata_hashloop.sh`. See [NTG.1 Raw Noise Sources] for
+  details.
+
+## Recording of Raw Entropy Data
+
+If the `invoke_testing.sh` is not helpful for performing the test, the following
+explanation outlines the specific test steps to be invoked manually.
+
+For recoding the raw entropic data, the user has to compile the code.
+To do that, he has to copy the following files into the recording directory
+prior compilation. These files are taken from his Jitter RNG implementation
+that he uses:
+
+	* jitterentropy-base.c
+
+	* jitterentropy.h
+
+	* jitterentropy-base-user.h
+
+Depending on the version of the Jitter RNG, the following commands have to
+be invoked for compiling the test tool:
+
+	* Jitter RNG 3.x: make -f Makefile.hashtime
+
+The test is now invoked with the following command:
+
+	* Jitter RNG 3.x:
+
+		./jitterentropy-hashtime > /dev/shm/jent-raw.data
+
+In addition, the collection of output data from the Jitter RNG must be
+compiled with the following command:
+
+	make -f Makefile.rng
+
+To generate output data from the Jitter RNG for validation, invoke:
+
+	./jitterentropy-rng 2> /dev/shm/jent.rngout
+
+The program is compiled to collect a sample of 10000000 events each (see 
+the ROUNDS parameter in Makefile).
+
+## NTG.1 Recording
+
+The NTG.1 raw data recording is provided with the shell script
+`invoke_testing_ntg1.sh`. This script generates the following sets of data with
+1,000,000 samples each:
+
+* raw data of the "common" runtime operation and behavior (this data applies
+to the random data generated by the Jitter RNG intended for reseeding a
+deterministic RNG),
+
+* raw data of the "hash loop" operation (this is the first of the two noise
+sources used to generate the first 256 bit output block intended to initialize
+a deterministic RNG), and
+
+* raw data for the "memory access loop" operation (this is the second noise
+source used to generate the first 256 bit output block intended to initialize
+a deterministic RNG).
+
+The generated data is intended to be processed with the
+`validation-runtime/processdata_ntg1.sh` tool which delivers the staticial
+data individually for the aforementioned data.
+
+## NTG.1 Raw Noise Sources
+
+BSI is interested in answering the following question: For NTG.1, two separate
+noise sources must be used. The Jitter RNG offers the memory access and the
+hash loop as raw noise sources. The question is how much entropy is delivered by
+each of the noise source individually.
+
+This question is relatively easy to answer for the hash loop, as the measurement
+of the Keccak execution timing hardly requires any memory access (and thus
+hardly has any interference with the memory access noise source), because
+on bigger CPUs like Intel, the Keccak state fits into registers and thus the
+"hash loop" measurement outlined in [NTG.1 Recording] measures this operation.
+This is due to the fact that the "hash loop" measurement exclusively times
+the Keccak operation. Nonetheless, if the hash loop provides insufficient
+data, the analysis script `invoke_testing_hashloop.sh` can be invoked. The
+data is analyzed with `validation-runtime/processdata_hashloop.sh`.
+
+However, for the memory access, only the access to L2 or higher caches or the
+main RAM are considered relevant, because the L1 at least to some degree used by
+the hash loop operation and the remainder of the Jitter RNG logic as well
+(e.g. the initial fetches). To achieve that testing of mainly the L2 cache, the
+script `invoke_testing_memloop.sh` invokes the memory access loop with the
+"deterministic" access pattern. This ensures the following:
+
+* the decision on which byte in the memory array to access is determined with
+  one ADD operation (as opposed to several instructions with the "quasi-random"
+  access pattern). This ensures that access to the L1 instruction cache is very
+  limited.
+  
+* apart from the calculation of the next byte to be accessed, only the byte
+  itself is read, modified with an ADD and AND operation and written back again.
+  This implies that again, the use of the L1 instruction cache is very
+  limited and therefore only the memory access is truly measured. When the
+  memory block is larger than the L1 cache, the memory access operation will
+  require at least L2 acesses. 
+  
+With this testing approach, the L1 cache impact is reduced to become irrelevant
+for the timing variations when selecting a memory block size that is larger than
+the L1 data cache size. This approach now allows to almost exclusively
+measure the timing variations derived from L2 or higher caches, or RAM itself.
+  
+The script `invoke_testing_memloop.sh` performs the testing with all commonly
+supported memory sizes. Along with the analysis script 
+`validation-runtime/processdata_memloop.sh` the entropy rate for each memory
+block size is calculated. When now the memory sizes that are larger than the
+tested CPU's L1 data cache are considered, the entropy rate that almost entirelyis derived from L2 is visible.
diff --git a/tests/raw-entropy/recording_userspace/invoke_testing.sh b/tests/raw-entropy/recording_userspace/invoke_testing.sh
new file mode 100755
index 00000000000..da589f0c0bb
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/invoke_testing.sh
@@ -0,0 +1,8 @@
+#!/bin/sh
+
+. ./invoke_testing_helper.sh
+
+initialization
+#lfsroutput
+raw_entropy
+raw_entropy_restart
diff --git a/tests/raw-entropy/recording_userspace/invoke_testing_fips.sh b/tests/raw-entropy/recording_userspace/invoke_testing_fips.sh
new file mode 100755
index 00000000000..a2366d3e3ea
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/invoke_testing_fips.sh
@@ -0,0 +1,8 @@
+#!/bin/sh
+
+. ./invoke_testing_helper.sh
+
+initialization
+#lfsroutput
+raw_entropy --force-fips
+raw_entropy_restart --force-fips
diff --git a/tests/raw-entropy/recording_userspace/invoke_testing_hashloop.sh b/tests/raw-entropy/recording_userspace/invoke_testing_hashloop.sh
new file mode 100755
index 00000000000..7b54d576446
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/invoke_testing_hashloop.sh
@@ -0,0 +1,45 @@
+#!/bin/sh
+#
+# This test is intended to analyze the hash lopp entropy rate. It invokes
+# the hash operation with all supported hash loop iterations and measures its
+# execution time.
+#
+# By providing the measurement of the hash loop iteration behavior, the impact
+# of the iteration count on the entropy rate can be analyzed.
+#
+
+. ./invoke_testing_helper.sh
+
+raw_entropy_ntg1_hashloop()
+{
+	local hashloop=$1
+	shift
+
+	echo "---"
+	echo "Obtaining $NUM_EVENTS raw entropy measurement from Jitter RNG"
+
+	local cmdopts="--hloopcnt ${hashloop} --hashloop $@"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	$JENT_HASHTIME $NUM_EVENTS 1 $OUTDIR/${NONIID_HASH_DATA}_${hashloop} $cmdopts
+
+	echo "---"
+}
+
+initialization
+
+################################################################################
+make -s -f Makefile.hashtime
+
+size=0
+while [ $size -le 7 ]
+do
+	raw_entropy_ntg1_hashloop $size --ntg1
+	size=$((size+1))
+done
+
+make -s -f Makefile.hashtime clean
diff --git a/tests/raw-entropy/recording_userspace/invoke_testing_helper.sh b/tests/raw-entropy/recording_userspace/invoke_testing_helper.sh
new file mode 100644
index 00000000000..21765b9f2ea
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/invoke_testing_helper.sh
@@ -0,0 +1,174 @@
+#!/bin/sh
+
+# Directory where to store the measurements
+OUTDIR=${OUTDIR:-"../results-measurements"}
+
+# Maximum number of entries to be extracted from the original file
+NUM_EVENTS=1000000
+
+# Number of restart tests
+NUM_EVENTS_RESTART=1000
+NUM_RESTART=1000
+
+NONIID_RESTART_DATA="jent-raw-noise-restart"
+NONIID_DATA="jent-raw-noise"
+NONIID_HASH_DATA="jent-raw-noise_hashloop"
+NONIID_HASH_RESTART_DATA="jent-raw-noise-hashloop-restart"
+NONIID_MEMLOOP_DATA="jent-raw-noise_memaccloop"
+NONIID_MEMLOOP_RESTART_DATA="jent-raw-noise-memaccloop-restart"
+IID_DATA="jent-conditioned.data"
+
+JENT_HASHTIME=${JENT_HASHTIME:-"./jitterentropy-hashtime"}
+
+# Define the maximum memory size
+# 0 -> use default
+# 1 -> JENT_MAX_MEMSIZE_1kB
+# ...
+# 20 -> JENT_MAX_MEMSIZE_512MB
+MAX_MEMORY_SIZE=0
+
+# If this variable is set to any value, the timer-less entropy source
+# is forced and tested
+FORCE_NOTIME_NOISE_SOURCE=""
+
+initialization()
+{
+	if [ ! -d $OUTDIR ]
+	then
+		mkdir $OUTDIR
+		if [ $? -ne 0 ]
+		then
+			echo "Creation of $OUTDIR failed"
+			exit 1
+		fi
+	fi
+
+	trap "make -s -f Makefile.rng clean; make -s -f Makefile.hashtime clean; exit" 0 1 2 3 15
+}
+
+lfsroutput()
+{
+	echo "Obtaining $NUM_EVENTS blocks of output from Jitter RNG"
+
+	make -s -f Makefile.rng
+
+	local cmdopts="--max-mem $MAX_MEMORY_SIZE"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	./jitterentropy-rng $NUM_EVENTS $cmdopts > $OUTDIR/$IID_DATA
+
+	make -s -f Makefile.rng clean
+}
+
+raw_entropy_restart()
+{
+	echo "Obtaining $NUM_RESTART raw entropy measurement with $NUM_EVENTS_RESTART restarts from Jitter RNG"
+
+	make -s -f Makefile.hashtime
+
+	local cmdopts="--max-mem $MAX_MEMORY_SIZE $@"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	$JENT_HASHTIME $NUM_EVENTS_RESTART $NUM_RESTART $OUTDIR/$NONIID_RESTART_DATA $cmdopts
+
+	make -s -f Makefile.hashtime clean
+}
+
+raw_entropy()
+{
+	echo "Obtaining $NUM_EVENTS raw entropy measurement from Jitter RNG"
+
+	make -s -f Makefile.hashtime
+
+	local cmdopts="--max-mem $MAX_MEMORY_SIZE $@"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	$JENT_HASHTIME $NUM_EVENTS 1 $OUTDIR/$NONIID_DATA $cmdopts
+
+	make -s -f Makefile.hashtime clean
+}
+
+
+raw_entropy_ntg1_hash()
+{
+	echo "Obtaining $NUM_EVENTS raw entropy measurement from Jitter RNG"
+
+	make -s -f Makefile.hashtime
+
+	local cmdopts="--max-mem $MAX_MEMORY_SIZE --hashloop $@"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	$JENT_HASHTIME $NUM_EVENTS 1 $OUTDIR/$NONIID_HASH_DATA $cmdopts
+
+	make -s -f Makefile.hashtime clean
+}
+
+raw_entropy_ntg1_hash_restart()
+{
+	echo "Obtaining $NUM_RESTART raw entropy measurement with $NUM_EVENTS_RESTART restarts from Jitter RNG"
+
+	make -s -f Makefile.hashtime
+
+	local cmdopts="--max-mem $MAX_MEMORY_SIZE --hashloop $@"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	$JENT_HASHTIME $NUM_EVENTS_RESTART $NUM_RESTART $OUTDIR/$NONIID_HASH_RESTART_DATA $cmdopts
+
+	make -s -f Makefile.hashtime clean
+}
+
+raw_entropy_ntg1_memacc()
+{
+	echo "Obtaining $NUM_EVENTS raw entropy measurement from Jitter RNG"
+
+	make -s -f Makefile.hashtime
+
+	local cmdopts="--max-mem $MAX_MEMORY_SIZE --memaccess $@"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	$JENT_HASHTIME $NUM_EVENTS 1 $OUTDIR/$NONIID_MEMLOOP_DATA $cmdopts
+
+	make -s -f Makefile.hashtime clean
+}
+
+raw_entropy_ntg1_memacc_restart()
+{
+	echo "Obtaining $NUM_RESTART raw entropy measurement with $NUM_EVENTS_RESTART restarts from Jitter RNG"
+
+	make -s -f Makefile.hashtime
+
+	local cmdopts="--max-mem $MAX_MEMORY_SIZE --memaccess $@"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	$JENT_HASHTIME $NUM_EVENTS_RESTART $NUM_RESTART $OUTDIR/$NONIID_MEMLOOP_RESTART_DATA $cmdopts
+
+	make -s -f Makefile.hashtime clean
+}
diff --git a/tests/raw-entropy/recording_userspace/invoke_testing_memloop.sh b/tests/raw-entropy/recording_userspace/invoke_testing_memloop.sh
new file mode 100755
index 00000000000..847d98554a4
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/invoke_testing_memloop.sh
@@ -0,0 +1,70 @@
+#!/bin/sh
+#
+# This test is intended to analyze the memory access entropy rate. It invokes
+# the memory access with all supported memory sizes and measures its execution
+# time.
+#
+# The testing disables the maximum memory check to allow analyzing all
+# memory sizes.
+#
+# Specifically with the deterministic memory access pattern, the measurement
+# is intended to show the access variations of the "just" the cache that
+# can retain the allocated memory, i.e. if L1 data cache is 128kBytes and
+# the test invocation allocates 32kByte, the L1 data cache variations are
+# measured. Contrary, if 1MByte memory is allocated, only the L2 cache is
+# measured, provided the L2 cache is larger than 1MByte. The reason for this
+# is the following:
+#
+# 1. The deterministic memory access performs very few operation outside the
+#    actually measured memory read and write operations: an ADD (for the loop
+#    counter), an ADD and an AND for the update of the memory value and an
+#    ADD and modulo operation to adjust the memory pointer. These operations
+#    are fed from the L1 data and instruction cache, but its impact is assumed
+#    to not significantly impact the actual memory access variation measurement.
+#
+# 2. The memory access pattern evenly tries to access bytes spaced blocksize
+#    bytes apart. Blocksize is larger than a cacheline. That means that (a)
+#    every byte requires at least a new cacheline to be populated, and (b)
+#    reading the same byte again only happens if all other bytes are accessed
+#    which implies that by using a memory size that is larger than L1, there
+#    will always be L1 data cache-misses for accessing the bytes in the memory.
+#
+
+. ./invoke_testing_helper.sh
+
+raw_entropy_ntg1_memloop()
+{
+	local memsize=$1
+	shift
+	local testtype=$1
+	shift
+
+	echo "---"
+	echo "Obtaining $NUM_EVENTS raw entropy measurement from Jitter RNG"
+
+	local cmdopts="--max-mem ${memsize} --memaccess $@"
+
+	if [ -n "$FORCE_NOTIME_NOISE_SOURCE" ]
+	then
+		cmdopts="$cmdopts --disable-internal-timer"
+	fi
+
+	$JENT_HASHTIME $NUM_EVENTS 1 $OUTDIR/${NONIID_MEMLOOP_DATA}_${testtype}${memsize} $cmdopts
+
+	echo "---"
+}
+
+initialization
+
+################################################################################
+# Measure with deterministic memory access
+CFLAGS="-DJENT_TEST_MEASURE_RAW_MEMORY_ACCESS -DJENT_TESTING_MEMSIZE_NO_BOUNDSCHECK" make -s -f Makefile.hashtime
+
+size=1
+while [ $size -le 20 ]
+do
+	raw_entropy_ntg1_memloop $size "deterministic" --ntg1
+	size=$((size+1))
+done
+
+make -s -f Makefile.hashtime clean
diff --git a/tests/raw-entropy/recording_userspace/invoke_testing_ntg1.sh b/tests/raw-entropy/recording_userspace/invoke_testing_ntg1.sh
new file mode 100755
index 00000000000..720809f17cf
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/invoke_testing_ntg1.sh
@@ -0,0 +1,13 @@
+#!/bin/sh
+
+. ./invoke_testing_helper.sh
+
+initialization
+#lfsroutput
+raw_entropy --ntg1
+raw_entropy_restart --ntg1
+raw_entropy_ntg1_hash --ntg1
+raw_entropy_ntg1_memacc --ntg1
+
+raw_entropy_ntg1_hash_restart --ntg1
+raw_entropy_ntg1_memacc_restart --ntg1
diff --git a/tests/raw-entropy/recording_userspace/jitterentropy b/tests/raw-entropy/recording_userspace/jitterentropy
new file mode 120000
index 00000000000..1b20c9fb816
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/jitterentropy
@@ -0,0 +1 @@
+../../../
\ No newline at end of file
diff --git a/tests/raw-entropy/recording_userspace/jitterentropy-hashtime.c b/tests/raw-entropy/recording_userspace/jitterentropy-hashtime.c
new file mode 100644
index 00000000000..b83ab8ae4e5
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/jitterentropy-hashtime.c
@@ -0,0 +1,453 @@
+/*
+ * Copyright (C) 2019 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include <inttypes.h>
+#include <stdlib.h>
+#include <limits.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <string.h>
+
+#ifdef _MSC_VER
+#include <io.h>
+#define open  _open
+#define close _close
+#else
+#include <unistd.h>
+#endif
+
+#include "jitterentropy-sha3.c"
+#include "jitterentropy-gcd.c"
+#include "jitterentropy-health.c"
+#include "jitterentropy-noise.c"
+#include "jitterentropy-timer.c"
+#include "jitterentropy-base.c"
+#include "jitterentropy-status.c"
+
+#ifndef REPORT_COUNTER_TICKS
+#define REPORT_COUNTER_TICKS 1
+#endif
+
+enum jent_es {
+	jent_common,		/* Common entropy source */
+	jent_hashloop,		/* SHA3 loop exclusively */
+	jent_memaccess_loop,	/* Memory access loop exclusively */
+};
+
+/***************************************************************************
+ * Statistical test logic not compiled for regular operation
+ ***************************************************************************/
+static int jent_one_test(const char *pathname, unsigned long rounds,
+			 unsigned int flags, unsigned int osr,
+			 enum jent_es jent_es, unsigned int loopcnt,
+			 int report_counter_ticks,
+			 unsigned int status)
+{
+	unsigned long size = 0;
+	struct rand_data *ec = NULL;
+	uint64_t *duration;
+#ifdef JENT_TEST_BINARY_OUTPUT
+	size_t recordsWritten;
+#endif
+	unsigned int (*measure_jitter)(struct rand_data *ec,
+			               uint64_t loop_cnt,
+				       uint64_t *ret_current_delta);
+
+	FILE *out = NULL;
+	int ret = 0;
+	unsigned int health_test_result;
+
+	duration = calloc(rounds, sizeof(uint64_t));
+	if (!duration)
+		return 1;
+
+	/*
+	 * Do not perform the common startup check as the health test may
+	 * disable the Jitter RNG. However, as we are in test mode, we
+	 * *want* to also know about insufficient entropy.
+	 * Thus, only perform the cryptographic self tests and go on.
+	 */
+#if 0
+	ret = jent_entropy_init_ex(osr, flags);
+	if (ret) {
+		printf("The initialization failed with error code %d\n", ret);
+		goto out;
+	}
+#else
+	jent_entropy_init_common_pre();
+#endif
+
+	/*
+	 * Use the internal allocation to prevent checking and updating the
+	 * OSR, memory size or hash loop count.
+	 */
+	ec = jent_entropy_collector_alloc_internal(osr, flags);
+	if (!ec) {
+		ret = 1;
+		goto out;
+	}
+
+	/*
+	 * early exit, when status is requested. Can be used to
+	 * compare config of measurements with runtime
+	 */
+	if (status) {
+		char status_str[1000];
+
+		ret = jent_status(ec, status_str, sizeof(status_str));
+		if (ret) {
+			printf("Fetching jent status failed with code: %d\n", ret);
+			goto out;
+		}
+		printf("%s", status_str);
+		ret = 0;
+		goto out;
+	}
+
+	if (!report_counter_ticks) {
+		/*
+		 * For this analysis, we want the raw values, not values that
+		 * have had common factors removed.
+		 */
+		ec->jent_common_timer_gcd = 1;
+	}
+
+	if (ec->enable_notime) {
+		jent_notime_settick(ec);
+	}
+
+	/* Enable full SP800-90B health test handling */
+	ec->fips_enabled = 1;
+
+	printf("Processing %s\n", pathname);
+
+	out = fopen(pathname, "w");
+	if (!out) {
+		ret = 1;
+		goto out;
+	}
+
+	/* Print the size of the memory region. */
+#ifdef JENT_RANDOM_MEMACCESS
+	(void)jent_memaccess_deterministic;
+	printf("Random memory access - Memory size: %" PRIu32 " - Hashloop count: %" PRIu32 "\n",
+	       ec->memmask + 1, ec->hashloopcnt * JENT_HASH_LOOP_INIT);
+#else
+	(void)jent_memaccess_pseudorandom;
+	printf("Deterministic memory access - Memory size: %" PRIu32 " - Hashloop count: %" PRIu32 "\n",
+	       ec->memmask + 1, ec->hashloopcnt * JENT_HASH_LOOP_INIT);
+#endif
+
+	switch (jent_es) {
+	case jent_hashloop:
+		measure_jitter = jent_measure_jitter_ntg1_sha3;
+		break;
+	case jent_memaccess_loop:
+		measure_jitter = jent_measure_jitter_ntg1_memaccess;
+		break;
+	case jent_common:
+	default:
+		measure_jitter = jent_measure_jitter;
+		break;
+	}
+
+	/* Prime the test */
+	if (jent_es == jent_common)
+		jent_measure_jitter(ec, 0, NULL);
+	for (size = 0; size < rounds; size++) {
+		/* Disregard stuck indicator */
+		measure_jitter(ec, loopcnt, &duration[size]);
+	}
+
+#ifdef JENT_TEST_BINARY_OUTPUT
+	recordsWritten = fwrite(duration, sizeof(uint64_t), rounds, out);
+	if(recordsWritten != rounds) fprintf(stderr, "Can't output data.\n");
+	#else
+	for (size = 0; size < rounds; size++)
+		fprintf(out, "%" PRIu64 "\n", duration[size]);
+#endif
+
+	if ((health_test_result = jent_health_failure(ec))) {
+		printf("The main context encountered the following health testing failure(s):");
+		if (health_test_result & JENT_RCT_FAILURE) printf(" RCT");
+		if (health_test_result & JENT_APT_FAILURE) printf(" APT");
+		if (health_test_result & JENT_LAG_FAILURE) printf(" Lag");
+		printf("\n");
+	}
+
+out:
+	free(duration);
+
+	if (out)
+		fclose(out);
+
+	if (ec) {
+		/* checks internally if timer was used, maybe NOOP */
+		jent_notime_unsettick(ec);
+		jent_entropy_collector_free(ec);
+	}
+
+	return ret;
+}
+
+/*
+ * Invoke the application.
+ *
+ * The options allowed for this application are as follows:
+ *
+ * <rounds per repeat> Number of raw values generated after one reset
+ * <number of repeats> Number of resets after one set of data generation is
+ * complete (used to generate the SP800-90B restart data matrix)
+ * <filename> File to store the output data in
+ * --ntg1 Enable flag JENT_NTG1
+ * --force-fips Enable flag JENT_FORCE_FIPS
+ * --disable-memory-access Enable flag JENT_DISABLE_MEMORY_ACCESS
+ * --disable-internal-timer Enable flag JENT_FORCE_INTERNAL_TIMER
+ * --force-internal-timer Enable flag JENT_FORCE_INTERNAL_TIMER
+ * --osr Apply the given OSR value
+ * --loopcnt Apply the given loop count value for the operation (i.e. apply it
+ *	     to the respecive used noise source(s))
+ * --max-mem Set the memory size of the memory block used for the memory access
+ *	     loop
+ * --hashloop Perform the measurement of the hash loop only
+ * --memaccess Perform the measurement of the memory access loop only
+ * --hloopcnt Number of hashloop operations at runtime
+ */
+int main(int argc, char * argv[])
+{
+	const char *file;
+	unsigned long i, rounds, repeats;
+	unsigned int flags = 0, osr = 0, loopcnt = 0;
+	unsigned int status = 0;
+	enum jent_es jent_es = jent_common;
+	int ret;
+	char pathname[4096];
+
+	if (argc < 4) {
+		printf("%s <rounds per repeat> <number of repeats> <filename> [--ntg1|--force-fips|--disable-memory-access|--disable-internal-timer|--force-internal-timer|--osr <OSR>|--loopcnt <NUM>|--max-mem <NUM>|--hashloop|--memaccess|--all-caches|--hloopcnt <NUM>|--status]\n", argv[0]);
+		return 1;
+	}
+
+	rounds = strtoul(argv[1], NULL, 10);
+	if (rounds >= UINT_MAX)
+		return 1;
+	argc--;
+	argv++;
+
+	repeats = strtoul(argv[1], NULL, 10);
+	if (repeats >= UINT_MAX)
+		return 1;
+	argc--;
+	argv++;
+
+	file = argv[1];
+	argc--;
+	argv++;
+
+	while (argc > 1) {
+		if (!strncmp(argv[1], "--ntg1", 6))
+			flags |= JENT_NTG1;
+		else if (!strncmp(argv[1], "--force-fips", 12))
+			flags |= JENT_FORCE_FIPS;
+		else if (!strncmp(argv[1], "--disable-memory-access", 23))
+			flags |= JENT_DISABLE_MEMORY_ACCESS;
+		else if (!strncmp(argv[1], "--disable-internal-timer", 24))
+			flags |= JENT_DISABLE_INTERNAL_TIMER;
+		else if (!strncmp(argv[1], "--force-internal-timer", 22))
+			flags |= JENT_FORCE_INTERNAL_TIMER;
+		else if (!strncmp(argv[1], "--all-caches", 12))
+			flags |= JENT_CACHE_ALL;
+		else if (!strncmp(argv[1], "--hashloop", 10))
+			jent_es |= jent_hashloop;
+		else if (!strncmp(argv[1], "--memaccess", 11))
+			jent_es |= jent_memaccess_loop;
+		else if (!strncmp(argv[1], "--osr", 5)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("OSR value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			if (val >= UINT_MAX)
+				return 1;
+			osr = (unsigned int)val;
+		} else if (!strncmp(argv[1], "--loopcnt", 9)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("Loop count value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			if (val >= UINT_MAX)
+				return 1;
+			loopcnt = (unsigned int)val;
+		} else if (!strncmp(argv[1], "--max-mem", 9)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("Maximum memory value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			switch (val) {
+			case 0:
+				/* Allow to set no option */
+				break;
+			case 1:
+				flags |= JENT_MAX_MEMSIZE_1kB;
+				break;
+			case 2:
+				flags |= JENT_MAX_MEMSIZE_2kB;
+				break;
+			case 3:
+				flags |= JENT_MAX_MEMSIZE_4kB;
+				break;
+			case 4:
+				flags |= JENT_MAX_MEMSIZE_8kB;
+				break;
+			case 5:
+				flags |= JENT_MAX_MEMSIZE_16kB;
+				break;
+			case 6:
+				flags |= JENT_MAX_MEMSIZE_32kB;
+				break;
+			case 7:
+				flags |= JENT_MAX_MEMSIZE_64kB;
+				break;
+			case 8:
+				flags |= JENT_MAX_MEMSIZE_128kB;
+				break;
+			case 9:
+				flags |= JENT_MAX_MEMSIZE_256kB;
+				break;
+			case 10:
+				flags |= JENT_MAX_MEMSIZE_512kB;
+				break;
+			case 11:
+				flags |= JENT_MAX_MEMSIZE_1MB;
+				break;
+			case 12:
+				flags |= JENT_MAX_MEMSIZE_2MB;
+				break;
+			case 13:
+				flags |= JENT_MAX_MEMSIZE_4MB;
+				break;
+			case 14:
+				flags |= JENT_MAX_MEMSIZE_8MB;
+				break;
+			case 15:
+				flags |= JENT_MAX_MEMSIZE_16MB;
+				break;
+			case 16:
+				flags |= JENT_MAX_MEMSIZE_32MB;
+				break;
+			case 17:
+				flags |= JENT_MAX_MEMSIZE_64MB;
+				break;
+			case 18:
+				flags |= JENT_MAX_MEMSIZE_128MB;
+				break;
+			case 19:
+				flags |= JENT_MAX_MEMSIZE_256MB;
+				break;
+			case 20:
+				flags |= JENT_MAX_MEMSIZE_512MB;
+				break;
+			default:
+				printf("Unknown maximum memory value\n");
+				return 1;
+			}
+		} else if (!strncmp(argv[1], "--hloopcnt", 10)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("Hash loop count value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			switch (val) {
+			case 0:
+				flags |= JENT_HASHLOOP_1;
+				break;
+			case 1:
+				flags |= JENT_HASHLOOP_2;
+				break;
+			case 2:
+				flags |= JENT_HASHLOOP_4;
+				break;
+			case 3:
+				flags |= JENT_HASHLOOP_8;
+				break;
+			case 4:
+				flags |= JENT_HASHLOOP_16;
+				break;
+			case 5:
+				flags |= JENT_HASHLOOP_32;
+				break;
+			case 6:
+				flags |= JENT_HASHLOOP_64;
+				break;
+			case 7:
+				flags |= JENT_HASHLOOP_128;
+				break;
+			default:
+				printf("Unknown hashloop value\n");
+				return 1;
+			}
+		} else if (!strncmp(argv[1], "--status", 8)) {
+			status = 1;
+		} else {
+			printf("Unknown option %s\n", argv[1]);
+			return 1;
+		}
+
+		argc--;
+		argv++;
+	}
+
+	for (i = 1; i <= repeats; i++) {
+#if defined(JENT_TEST_BINARY_OUTPUT)
+		snprintf(pathname, sizeof(pathname), "%s-%.4lu-u64.bin", file, i);
+#else
+		snprintf(pathname, sizeof(pathname), "%s-%.4lu.data", file, i);
+#endif
+
+		ret = jent_one_test(pathname, rounds, flags, osr, jent_es,
+				    loopcnt, REPORT_COUNTER_TICKS, status);
+
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
diff --git a/tests/raw-entropy/recording_userspace/jitterentropy-osr.c b/tests/raw-entropy/recording_userspace/jitterentropy-osr.c
new file mode 100644
index 00000000000..394500f05ed
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/jitterentropy-osr.c
@@ -0,0 +1,405 @@
+/*
+ * Copyright (C) 2019 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include <stdlib.h>
+#include <limits.h>
+#include <stdio.h>
+#include <string.h>
+#include <inttypes.h>
+#include <math.h>
+#include <float.h>
+#include <assert.h>
+#include <time.h>
+
+#include "jitterentropy.h"
+#include "jitterentropy-internal.h"
+
+/* We use a linear interpolation to estimate where the value is going to be.
+ * The way these variable are named, this is technically the inverse function
+ * for the resulting line, as we are trying to get the expected osr for a
+ * provided time.
+ *
+ * Recall that point-point form for a line is
+ * y - y1 = ((y2 - y1)/(x2 - x1))*(x - x1)
+ * which is valid for non-vertical lines (i.e., so long as x1 != x2)
+ * We actually want the functional inverse of this, so solving for x, we get
+ * (y - y1) * ((x2 - x1) / (y2 - y1)) + x1 = x
+ * This is valid so long as y2 != y1.
+ * This functional inverse is the form that we use here.
+ */
+double linearInverse(double y, double x1, double y1, double x2, double y2) {
+	assert(fabs(y1-y2)>=DBL_EPSILON);
+	return (y-y1)*((x2-x1)/(y2-y1)) + x1;
+}
+
+/* Returns the number of nanoseconds per output for the selected flags and osr. */
+uint64_t jent_output_time(uint64_t rounds, unsigned int osr, unsigned int flags)
+{
+	struct rand_data *ec_nostir;
+	struct timespec start, finish;
+	uint64_t runtime;
+	int ret;
+
+	ret = jent_entropy_init_ex(osr, flags);
+	if (ret) {
+		fprintf(stderr, "The initialization failed with error code %d\n", ret);
+		return 1;
+	}
+
+	ec_nostir = jent_entropy_collector_alloc(osr, flags);
+
+	if (timespec_get(&start, TIME_UTC) == 0) {
+		fprintf(stderr, "Unable to get start time\n");
+		return 1;
+	}
+	
+	if (!ec_nostir) {
+		fprintf(stderr, "Jitter RNG handle cannot be allocated\n");
+		return 1;
+	}
+
+	for (unsigned long size = 0; size < rounds; size++) {
+		char tmp[32];
+
+		if (0 > jent_read_entropy_safe(&ec_nostir, tmp, sizeof(tmp))) {
+			fprintf(stderr, "FIPS 140-2 continuous test failed\n");
+			return 1;
+		}
+	}
+
+	if (timespec_get(&finish, TIME_UTC) == 0) {
+		fprintf(stderr, "Unable to get finish time\n");
+		return 1;
+	}
+	runtime = ((uint64_t)finish.tv_sec * UINT64_C(1000000000) + (uint64_t)finish.tv_nsec) - ((uint64_t)start.tv_sec * UINT64_C(1000000000) + (uint64_t)start.tv_nsec);
+
+	jent_entropy_collector_free(ec_nostir);
+
+	return runtime / (uint64_t)rounds;
+}
+
+int main(int argc, char * argv[])
+{
+	unsigned long rounds;
+	unsigned int flags = 0;
+	char *endtimeparam;
+	double timeBoundIn;
+	uint64_t timeBound;
+	unsigned int maxBound, minBound, firstLinearGuess, secondLinearGuess;
+	uint64_t minTime, maxTime, firstLinearTime, secondLinearTime;
+
+	if (argc < 2) {
+		fprintf(stderr, "%s <number of measurements> <target time> [--ntg1|--force-fips|--disable-memory-access|--disable-internal-timer|--force-internal-timer|--max-mem <NUM>|--hloopcnt <NUM>|--all-caches]\n", argv[0]);
+		return 1;
+	}
+
+	rounds = strtoul(argv[1], NULL, 10);
+	if ((rounds >= UINT_MAX) || (rounds == 0))
+		return 1;
+	argc--;
+	argv++;
+
+	timeBoundIn = strtod(argv[1], &endtimeparam);
+	if ((timeBoundIn <= 0.0) || (*endtimeparam != '\0'))
+		return 1;
+
+	/* The time upper bound, expressed as an integer number of nanoseconds. */
+	timeBound = (uint64_t)floor(timeBoundIn * 1000000000.0);
+	argc--;
+	argv++;
+
+	while (argc > 1) {
+		if (!strncmp(argv[1], "--ntg1", 6))
+			flags |= JENT_NTG1;
+		else if (!strncmp(argv[1], "--force-fips", 12))
+			flags |= JENT_FORCE_FIPS;
+		else if (!strncmp(argv[1], "--disable-memory-access", 23))
+			flags |= JENT_DISABLE_MEMORY_ACCESS;
+		else if (!strncmp(argv[1], "--disable-internal-timer", 24))
+			flags |= JENT_DISABLE_INTERNAL_TIMER;
+		else if (!strncmp(argv[1], "--force-internal-timer", 22))
+			flags |= JENT_FORCE_INTERNAL_TIMER;
+		else if (!strncmp(argv[1], "--all-caches", 12))
+			flags |= JENT_CACHE_ALL;
+		else if (!strncmp(argv[1], "--max-mem", 9)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("Maximum memory value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			switch (val) {
+			case 0:
+				/* Allow to set no option */
+				break;
+			case 1:
+				flags |= JENT_MAX_MEMSIZE_1kB;
+				break;
+			case 2:
+				flags |= JENT_MAX_MEMSIZE_2kB;
+				break;
+			case 3:
+				flags |= JENT_MAX_MEMSIZE_4kB;
+				break;
+			case 4:
+				flags |= JENT_MAX_MEMSIZE_8kB;
+				break;
+			case 5:
+				flags |= JENT_MAX_MEMSIZE_16kB;
+				break;
+			case 6:
+				flags |= JENT_MAX_MEMSIZE_32kB;
+				break;
+			case 7:
+				flags |= JENT_MAX_MEMSIZE_64kB;
+				break;
+			case 8:
+				flags |= JENT_MAX_MEMSIZE_128kB;
+				break;
+			case 9:
+				flags |= JENT_MAX_MEMSIZE_256kB;
+				break;
+			case 10:
+				flags |= JENT_MAX_MEMSIZE_512kB;
+				break;
+			case 11:
+				flags |= JENT_MAX_MEMSIZE_1MB;
+				break;
+			case 12:
+				flags |= JENT_MAX_MEMSIZE_2MB;
+				break;
+			case 13:
+				flags |= JENT_MAX_MEMSIZE_4MB;
+				break;
+			case 14:
+				flags |= JENT_MAX_MEMSIZE_8MB;
+				break;
+			case 15:
+				flags |= JENT_MAX_MEMSIZE_16MB;
+				break;
+			case 16:
+				flags |= JENT_MAX_MEMSIZE_32MB;
+				break;
+			case 17:
+				flags |= JENT_MAX_MEMSIZE_64MB;
+				break;
+			case 18:
+				flags |= JENT_MAX_MEMSIZE_128MB;
+				break;
+			case 19:
+				flags |= JENT_MAX_MEMSIZE_256MB;
+				break;
+			case 20:
+				flags |= JENT_MAX_MEMSIZE_512MB;
+				break;
+			default:
+				printf("Unknown maximum memory value\n");
+				return 1;
+			}
+		} else if (!strncmp(argv[1], "--hloopcnt", 10)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("Hash loop count value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			switch (val) {
+			case 0:
+				flags |= JENT_HASHLOOP_1;
+				break;
+			case 1:
+				flags |= JENT_HASHLOOP_2;
+				break;
+			case 2:
+				flags |= JENT_HASHLOOP_4;
+				break;
+			case 3:
+				flags |= JENT_HASHLOOP_8;
+				break;
+			case 4:
+				flags |= JENT_HASHLOOP_16;
+				break;
+			case 5:
+				flags |= JENT_HASHLOOP_32;
+				break;
+			case 6:
+				flags |= JENT_HASHLOOP_64;
+				break;
+			case 7:
+				flags |= JENT_HASHLOOP_128;
+				break;
+			default:
+				printf("Unknown hashloop value\n");
+				return 1;
+			}
+		} else {
+			fprintf(stderr, "Unknown option %s\n", argv[1]);
+			return 1;
+		}
+
+		argc--;
+		argv++;
+	}
+
+	/* We don't start with a maxBound. */
+	maxBound = 0;
+	maxTime = 0;
+
+	/* Verify the first invariant: generation using minBound occurs in less than or equal time than the targeted time. */
+	minBound = JENT_MIN_OSR;
+	if((minTime = jent_output_time(rounds, minBound, flags)) > timeBound) {
+		fprintf(stderr, "Minimum osr %u exceeds the target time. Invariant not met.\n", minBound);
+		return 1;
+	} else
+		fprintf(stderr, "A minimum was found: osr upper bound is >= %u.\n", minBound);
+
+	/* If there were no constant value in the linear expression, then we could estimate a cutoff
+	 * using only this timing. We imagine that there is a fixed cost, so simple division overestimates
+	 * the time cost per osr, and so this produces a likely underestimate.
+	 */
+	firstLinearGuess = (unsigned int)(timeBound / (1U + minTime / minBound));
+	fprintf(stderr, "The initial linear estimate is osr=%u\n", firstLinearGuess);
+	firstLinearTime = jent_output_time(rounds, firstLinearGuess, flags);
+
+	/* We now have two points (minBound, minTime) and (firstLinearGuess, firstLinearTime), so we can
+	 * perform a full linear interpolation.
+	 * We are presently looking for an overestimate, so let's round up here.
+	 */
+	secondLinearGuess = (unsigned int)ceil(linearInverse((double)timeBound, (double)minBound, (double)minTime, (double)firstLinearGuess, (double)firstLinearTime));
+	fprintf(stderr, "Linear interpolation suggests a cutoff of %u\n", secondLinearGuess);
+
+	/* These estimates were done in two related ways, but they could have produced the same value.
+	 * Looking at the timing of two identical guesses isn't helpful, so adjust the result in this case.*/
+	if(secondLinearGuess == firstLinearGuess) {
+		secondLinearGuess++;
+	}
+	secondLinearTime = jent_output_time(rounds, secondLinearGuess, flags);
+
+	/* We now expect that secondLinearGuess > firstLinearGuess but weird things could have occurred.
+	 * They can't be equal, by the above adjustment.
+	 * Exchange them if they don't have the expected relationship.
+	 */
+	if(secondLinearGuess < firstLinearGuess) {
+		uint64_t tmpTime;
+		unsigned int tmpGuess;
+
+		tmpGuess = firstLinearGuess;
+		tmpTime = firstLinearTime;
+
+		firstLinearGuess = secondLinearGuess;
+		firstLinearTime = secondLinearTime;
+
+		secondLinearGuess = tmpGuess;
+		secondLinearTime = tmpTime;
+	}
+
+	/* Now secondLinearGuess > firstLinearGuess, and the time values should have a similar relationship. */
+	assert(secondLinearTime > firstLinearTime);
+
+	/* Use the linear interpolation guesses as bounds where possible. */
+	if(firstLinearTime > timeBound) {
+		/* Here, we have timeBound < firstLinearTime < secondLinearTime.
+		 * In this case, the linear interpolations didn't yield a minBound
+		 * so we'll proceed with the initial minBound.
+		 */
+		maxBound = firstLinearGuess;
+		maxTime = firstLinearTime;
+	} else if(secondLinearTime > timeBound) {
+		/* Here, we have firstLinearTime <= timeBound < secondLinearTime.
+		 * so the linear interpolations provide both a minBound and maxBound. */
+		minBound = firstLinearGuess;
+		minTime = firstLinearTime;
+		maxBound = secondLinearGuess;
+		maxTime = secondLinearTime;
+	} else {
+		/* here, we have know that firstLinearTime < secondLinearTime <= timeBound */
+		/* so linear interpolation didn't supply a maxBound, and will have to look for it. */
+		minBound = secondLinearGuess;
+		minTime = secondLinearTime;
+	}
+
+	/* If we don't yet have a maxBound, find one. This will also adjust minBound up as the search goes.*/
+	if(maxBound == 0) {
+		maxBound = minBound*2;
+		fprintf(stderr, "Trying to find a maximum: %u", maxBound);
+		/* Locate the maxBound */
+		while((maxTime = jent_output_time(rounds, maxBound, flags)) <= timeBound) {
+			minBound = maxBound;
+			minTime = maxTime;
+			maxBound = maxBound * 2;
+			fprintf(stderr, " %u", maxBound);
+			assert(maxBound > minBound);
+		}
+		fprintf(stderr, ".\nMaximum found: osr upper bound is < %u.\n", maxBound);
+	}
+
+	fprintf(stderr, "Desired osr upper bound is in [%u, %u)\n", minBound, maxBound);
+	assert(maxBound > minBound);
+	assert(maxTime > minTime);
+	assert(maxTime > timeBound);
+	assert(minTime <= timeBound);
+
+	/* All invariants are now verified:
+	 * maxBound > minBound
+	 * maxTime > timeBound >= minTime
+	 *
+	 * We now perform a binary search (if necessary).
+	 */
+	while(maxBound - minBound > 1) {
+		unsigned int curosr;
+		uint64_t curTime;
+		/* Calculate (minBound + maxBound)/2 without risk of overflow. */
+		curosr = minBound + (maxBound - minBound) / 2;
+		assert(curosr > minBound);
+		assert(curosr < maxBound);
+
+		fprintf(stderr, "Trying osr=%u. ", curosr);
+		curTime = jent_output_time(rounds, curosr, flags);
+		assert(curTime > minTime);
+		assert(curTime < maxTime);
+
+		if(curTime <= timeBound) {
+			fprintf(stderr, "Timing is less than or equal to the target time. ");
+			minBound = curosr;
+			minTime = curTime;
+		} else {
+			fprintf(stderr, "Timing is greater than the target time. ");
+			maxBound = curosr;
+			maxTime = curTime;
+		}
+
+		fprintf(stderr, "Desired osr upper bound is in [%u, %u)\n", minBound, maxBound);
+		assert(maxBound > minBound);
+		assert(maxTime > minTime);
+		assert(maxTime > timeBound);
+		assert(minTime <= timeBound);
+	}
+
+	printf("%u\n", minBound);
+			
+	return 0;
+}
diff --git a/tests/raw-entropy/recording_userspace/jitterentropy-rng.c b/tests/raw-entropy/recording_userspace/jitterentropy-rng.c
new file mode 100644
index 00000000000..5a010b75010
--- /dev/null
+++ b/tests/raw-entropy/recording_userspace/jitterentropy-rng.c
@@ -0,0 +1,247 @@
+/*
+ * Copyright (C) 2019 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+#include <stdlib.h>
+#include <limits.h>
+#include <stdio.h>
+#include <string.h>
+
+#include "jitterentropy.h"
+
+int main(int argc, char * argv[])
+{
+	unsigned long long size, rounds;
+	int ret = 0;
+	unsigned int flags = 0, osr = 0;
+	struct rand_data *ec_nostir;
+	char status[1000];
+	int hex = 0;
+	size_t i;
+
+	if (argc < 2) {
+		printf("%s <number of measurements> [--ntg1|--force-fips|--disable-memory-access|--disable-internal-timer|--force-internal-timer|--all-caches|--osr <OSR>|--max-mem <NUM>|--hloopcnt <NUM>|--hex]\n", argv[0]);
+		return 1;
+	}
+
+	rounds = strtoull(argv[1], NULL, 10);
+	if (rounds >= ULLONG_MAX)
+		return 1;
+	argc--;
+	argv++;
+
+	while (argc > 1) {
+		if (!strncmp(argv[1], "--ntg1", 6))
+			flags |= JENT_NTG1;
+		else if (!strncmp(argv[1], "--force-fips", 12))
+			flags |= JENT_FORCE_FIPS;
+		else if (!strncmp(argv[1], "--disable-memory-access", 23))
+			flags |= JENT_DISABLE_MEMORY_ACCESS;
+		else if (!strncmp(argv[1], "--disable-internal-timer", 24))
+			flags |= JENT_DISABLE_INTERNAL_TIMER;
+		else if (!strncmp(argv[1], "--force-internal-timer", 22))
+			flags |= JENT_FORCE_INTERNAL_TIMER;
+		else if (!strncmp(argv[1], "--all-caches", 12))
+			flags |= JENT_CACHE_ALL;
+		else if (!strncmp(argv[1], "--osr", 5)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("OSR value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			if (val >= UINT_MAX)
+				return 1;
+			osr = (unsigned int)val;
+		} else if (!strncmp(argv[1], "--max-mem", 9)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("Maximum memory value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			switch (val) {
+			case 0:
+				/* Allow to set no option */
+				break;
+			case 1:
+				flags |= JENT_MAX_MEMSIZE_1kB;
+				break;
+			case 2:
+				flags |= JENT_MAX_MEMSIZE_2kB;
+				break;
+			case 3:
+				flags |= JENT_MAX_MEMSIZE_4kB;
+				break;
+			case 4:
+				flags |= JENT_MAX_MEMSIZE_8kB;
+				break;
+			case 5:
+				flags |= JENT_MAX_MEMSIZE_16kB;
+				break;
+			case 6:
+				flags |= JENT_MAX_MEMSIZE_32kB;
+				break;
+			case 7:
+				flags |= JENT_MAX_MEMSIZE_64kB;
+				break;
+			case 8:
+				flags |= JENT_MAX_MEMSIZE_128kB;
+				break;
+			case 9:
+				flags |= JENT_MAX_MEMSIZE_256kB;
+				break;
+			case 10:
+				flags |= JENT_MAX_MEMSIZE_512kB;
+				break;
+			case 11:
+				flags |= JENT_MAX_MEMSIZE_1MB;
+				break;
+			case 12:
+				flags |= JENT_MAX_MEMSIZE_2MB;
+				break;
+			case 13:
+				flags |= JENT_MAX_MEMSIZE_4MB;
+				break;
+			case 14:
+				flags |= JENT_MAX_MEMSIZE_8MB;
+				break;
+			case 15:
+				flags |= JENT_MAX_MEMSIZE_16MB;
+				break;
+			case 16:
+				flags |= JENT_MAX_MEMSIZE_32MB;
+				break;
+			case 17:
+				flags |= JENT_MAX_MEMSIZE_64MB;
+				break;
+			case 18:
+				flags |= JENT_MAX_MEMSIZE_128MB;
+				break;
+			case 19:
+				flags |= JENT_MAX_MEMSIZE_256MB;
+				break;
+			case 20:
+				flags |= JENT_MAX_MEMSIZE_512MB;
+				break;
+			default:
+				printf("Unknown maximum memory value\n");
+				return 1;
+			}
+		} else if (!strncmp(argv[1], "--hloopcnt", 10)) {
+			unsigned long val;
+
+			argc--;
+			argv++;
+			if (argc <= 1) {
+				printf("Hash loop count value missing\n");
+				return 1;
+			}
+
+			val = strtoul(argv[1], NULL, 10);
+			switch (val) {
+			case 0:
+				flags |= JENT_HASHLOOP_1;
+				break;
+			case 1:
+				flags |= JENT_HASHLOOP_2;
+				break;
+			case 2:
+				flags |= JENT_HASHLOOP_4;
+				break;
+			case 3:
+				flags |= JENT_HASHLOOP_8;
+				break;
+			case 4:
+				flags |= JENT_HASHLOOP_16;
+				break;
+			case 5:
+				flags |= JENT_HASHLOOP_32;
+				break;
+			case 6:
+				flags |= JENT_HASHLOOP_64;
+				break;
+			case 7:
+				flags |= JENT_HASHLOOP_128;
+				break;
+			default:
+				printf("Unknown hashloop value\n");
+				return 1;
+			}
+		} else if (!strncmp(argv[1], "--hex", 5)) {
+			hex = 1;
+		} else {
+			printf("Unknown option %s\n", argv[1]);
+			return 1;
+		}
+
+		argc--;
+		argv++;
+	}
+
+	ret = jent_entropy_init_ex(osr, flags);
+	if (ret) {
+		printf("The initialization failed with error code %d\n", ret);
+		return ret;
+	}
+
+	ec_nostir = jent_entropy_collector_alloc(osr, flags);
+	if (!ec_nostir) {
+		printf("Jitter RNG handle cannot be allocated\n");
+		return 1;
+	}
+
+	if (jent_status(ec_nostir, status, sizeof(status))) {
+		printf("Cannot obtain status information\n");
+		ret = 1;
+		goto out;
+	}
+
+	fprintf(stderr, "%s", status);
+
+	for (size = 0; size < rounds; size++) {
+		uint8_t tmp[32];
+
+		if (0 > jent_read_entropy_safe(&ec_nostir, (char*)tmp, sizeof(tmp))) {
+			fprintf(stderr, "FIPS 140-3 health test failed\n");
+			ret = 1;
+			goto out;
+		}
+		if (hex) {
+			for (i = 0; i < sizeof(tmp); ++i) {
+				fprintf(stdout, "%02X", (unsigned int)tmp[i]);
+			}
+		} else {
+			fwrite(&tmp, sizeof(tmp), 1, stdout);
+		}
+	}
+
+	ret = 0;
+
+out:
+	jent_entropy_collector_free(ec_nostir);
+	return ret;
+}
diff --git a/tests/raw-entropy/validation-restart/Makefile b/tests/raw-entropy/validation-restart/Makefile
new file mode 100644
index 00000000000..0b877617943
--- /dev/null
+++ b/tests/raw-entropy/validation-restart/Makefile
@@ -0,0 +1,31 @@
+# Compile Noise Source as user space application
+
+CC ?= gcc
+override CFLAGS +=-pedantic -Wall -Wextra -O2
+
+program_NAME := extractlsb
+#program_C_SRCS := $(wildcard *.c)
+program_C_SRCS := extractlsb.c
+program_C_OBJS := ${program_C_SRCS:.c=.o}
+program_OBJS := $(program_C_OBJS)
+
+program_INCLUDE_DIRS :=
+program_LIBRARY_DIRS :=
+program_LIBRARIES := rt
+
+CPPFLAGS += $(foreach includedir,$(program_INCLUDE_DIRS),-I$(includedir))
+LDFLAGS += $(foreach librarydir,$(program_LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS += $(foreach library,$(program_LIBRARIES),-l$(library))
+
+.PHONY: all clean distclean
+
+all: $(program_NAME)
+
+$(program_NAME): $(program_OBJS)
+	$(CC) $(program_OBJS) -o $(program_NAME) $(LDFLAGS)
+
+clean:
+	@- $(RM) $(program_NAME)
+	@- $(RM) $(program_OBJS)
+
+distclean: clean
diff --git a/tests/raw-entropy/validation-restart/README.md b/tests/raw-entropy/validation-restart/README.md
new file mode 100644
index 00000000000..bb688098b39
--- /dev/null
+++ b/tests/raw-entropy/validation-restart/README.md
@@ -0,0 +1,67 @@
+# Validation of Raw Entropy Data Restart Test
+
+This validation tool processes the restart raw entropy data compliant to
+SP800-90B section 3.1.4.
+
+Each restart must be recorded in a single file where each raw entropy
+value is stored on one line.
+
+## Prerequisites
+
+To execute the testing, you need:
+
+	* NIST SP800-90B tool from:
+		https://github.com/usnistgov/SP800-90B_EntropyAssessment
+
+	* Obtain the sample data recorded on the target platforms
+
+	* Configure processdata.sh with proper parameter values
+
+### Executation
+
+Use one of the following tools:
+
+* Common case: `processdata.sh` obtains the entropy rate for the restart test
+  data obtained with `invoke_testing.sh` or `invoke_testing_fips.sh`.
+  
+* NTG.1 case: `processdata_ntg.sh` obtains the entropy rate for the restart
+  test data obtained with `invoke_testing_ntg1.sh`.
+
+## Conclusion
+
+The conclusion you have to draw is the following: To generate a 256 bit block,
+the Jitter RNG obtains 256 time deltas (one time delta per bit at least, unless
+the Jitter RNG performs oversampling). So, if you obtain a result that the
+minimum entropy is more than 1/OSR (common case) or 8/OSR (NTG.1 case) bits
+of entropy (per time delta), the one Jitter RNG output data block is believed
+to have (close to) full entropy. Otherwise it will have relatively less entropy.
+
+### Parameters of processdata_helper.sh
+
+LOGFILE: Name of the log file. The default is $RESULTS_DIR/processdata.log.
+
+EATOOL: Path of the program used from the Entropy Assessment restart tool
+(usually, ea_restart).
+
+BUILD_EXTRACT: Indicates whether the script will build the extractlsb program.
+The default is "yes".
+
+MASK_LIST: Indicates the extraction method from each sample item. You can
+indicate one or more methods; the script will generate one bit stream data
+file set (var and single) for each extraction method. See below for a more
+detailed explanation.
+
+MAX_EVENTS: the size of the sample that will be extracted from the sample data.
+The default is 100000 (a 1% of the size of the sample file specified in the
+ROUNDS define macro). Notice that the minimum value suggested by SP800-90B is
+1000000, so you'll have to increase the default value (notice that this
+severely impacts in the performance and memory requirements of the python tool).
+
+### Parameters of processdata.sh
+
+ENTROPYDATA_DIR: Location of the sample data files (with .data extension)
+
+RESULTS_DIR: Location for the interim data bit streams (var and single),
+and results.
+
+[1] https://github.com/usnistgov/SP800-90B_EntropyAssessment
diff --git a/tests/raw-entropy/validation-restart/analyze_options.sh b/tests/raw-entropy/validation-restart/analyze_options.sh
new file mode 100755
index 00000000000..a48d05568fa
--- /dev/null
+++ b/tests/raw-entropy/validation-restart/analyze_options.sh
@@ -0,0 +1,118 @@
+#!/bin/bash
+#
+# Tool to validaets the test results for various Jitter RNG memory settings
+#
+# This tool is only needed if you have insufficient entropy. See ../README.md
+# for details
+#
+
+RESULT="../results-restart-multi"
+ENT_DIR="../results-measurements"
+RES_DIR="../results-analysis-restart"
+NUM_CPU=1
+USED_CPUS=0
+
+echo -e "Number of blocks\tBlocksize\tmin entropy" > $RESULT
+
+trap "make clean" 0 1 2 3 15
+make clean
+make
+
+crunch_numbers() {
+	local source=$1
+	local target=$2
+
+	if [ $USED_CPUS -eq $NUM_CPU ]
+	then
+		# wait for all
+		wait
+		USED_CPUS=0
+	fi
+
+	if [ ! -d $target ]
+	then
+		USED_CPUS=$(($USED_CPUS+1))
+
+		( BUILD_EXTRACT="no" ENTROPYDATA_DIR=$source RESULTS_DIR=$target ./processdata.sh ) &
+	fi
+}
+
+linearmem_written=0
+calc() {
+	local crunch=$1
+
+	for memsize in 32768 65536 131072 262144 524288 1048576 2097152 4194304 8388608 16777216 33554432 67108864 134217728 268435456 536870912
+	do
+		for blocks in 64 128 256 512 1024 2048 4096 8192 16384
+		do
+			for blocksize in 32 64 128 256 512 1024 2048 4096 8192 16384
+			do
+				local target="$RES_DIR-${blocks}blocks-${blocksize}blocksize-${memsize}bytes"
+				local source="$ENT_DIR-${blocks}blocks-${blocksize}blocksize-${memsize}bytes"
+
+				if [ ! -d "$source" ]
+				then
+					continue
+				fi
+
+				if [ $linearmem_written -eq 0 ]
+				then
+					echo -e "Max memory size\tNumber of blocks\tBlocksize\tmin entropy" > $RESULT
+					linearmem_written=1
+				fi
+
+				if [ $crunch -eq 0 ]
+				then
+					ent=$(grep min $target/jent-raw-noise-restart-consolidated.minentropy_FF_8bits.var.txt | cut -d ":" -f 2)
+					echo -e "$memsize\t$blocks\t$blocksize\t$ent" >> $RESULT
+				else
+					crunch_numbers $source $target
+				fi
+			done
+		done
+	done
+}
+
+randmem_written=0
+calc_randmem() {
+	local crunch=$1
+
+	for bits in 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26
+	do
+		local target="$RES_DIR-random_memaccess-${bits}bits-${memsize}bytes"
+		local source="$ENT_DIR-random_memaccess-${bits}bits-${memsize}bytes"
+
+		if [ ! -d "$source" ]
+		then
+			continue
+		fi
+
+		if [ $randmem_written -eq 0 ]
+		then
+			echo -e "Number of bits\tmin entropy" > $RESULT
+			randmem_written=1
+		fi
+
+		if [ $crunch -eq 0 ]
+		then
+			ent=$(grep min $target/jent-raw-noise-restart-consolidated.minentropy_FF_8bits.var.txt | cut -d ":" -f 2)
+			echo -e "$bits\t$ent" >> $RESULT
+		else
+			crunch_numbers $source $target
+		fi
+	done
+}
+
+if [ -f /proc/cpuinfo ]
+then
+	NUM_CPU=$(cat /proc/cpuinfo  | grep processor | tail -n1 | cut -d":" -f 2)
+	NUM_CPU=$(($NUM_CPU+1))
+fi
+
+calc_randmem 1
+wait
+calc_randmem 0
+
+calc 1
+wait
+calc 0
diff --git a/tests/raw-entropy/validation-restart/extractlsb.c b/tests/raw-entropy/validation-restart/extractlsb.c
new file mode 100644
index 00000000000..747889b2aa7
--- /dev/null
+++ b/tests/raw-entropy/validation-restart/extractlsb.c
@@ -0,0 +1,221 @@
+/*
+ * Copyright (C) 2019 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+/*
+ * The tool extracts the 4 or 8 LSB of the high-res time stamp and
+ * concatenates them to form a binary data stream.
+ *
+ */
+
+#include <sys/types.h>
+#include <sys/stat.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <stdint.h>
+#include <unistd.h>
+#include <fcntl.h>
+#include <string.h>
+
+#define BITS_PER_SAMPLE 64
+
+/*
+	Extract bits from sample based on significant bit mask
+*/
+
+static unsigned char extract(uint64_t sample, uint64_t mask)
+{
+	unsigned char byte = 0;
+	int i, j = 0;
+
+	for (i = 0; i < BITS_PER_SAMPLE && mask; i++) {
+		if (mask & 1) {
+			byte |= (sample & 1) << j;
+			j++;
+		}
+		mask >>= 1;
+		sample >>= 1;
+	}
+	return (byte);
+}
+
+/*
+	Convert mask in hexadecimal format to binary
+*/
+
+static int hextolong(char *p_strmask, uint64_t *p_mask)
+{
+
+	uint64_t mask = 0;
+	int count = 0;
+
+	while (*p_strmask) {
+		count++;
+		mask <<= 4;
+
+		if ((*p_strmask >= '0') && (*p_strmask <= '9'))
+			mask |= *p_strmask - '0';
+		else if ((*p_strmask >= 'A') && (*p_strmask <= 'F'))
+			mask |= *p_strmask - 'A' + 10;
+		else if ((*p_strmask >= '0') && (*p_strmask <= '9'))
+			mask |= *p_strmask - 'a' + 10;
+		else
+			return -1;
+
+		p_strmask++;
+	}
+
+	if (count > 16)
+		return(-1);
+
+	*p_mask = mask;
+	return(0);
+}
+
+/*
+	Count the number of bits on
+*/
+
+static int bitcount(uint64_t mask)
+{
+	int i, j = 0;
+
+	for (i = 0; i < BITS_PER_SAMPLE && mask; i++) {
+		if (mask & 1) {
+			j++;
+		}
+		mask >>= 1;
+	}
+	return (j);
+}
+
+/*
+	Print 64 bits of long word masking with '-' those not matching value
+*/
+
+static char *printbits(uint64_t sample, int value)
+{
+	static char buf[BITS_PER_SAMPLE + 9];
+	char *p_buf = buf + sizeof(buf) - 1;
+	int i;
+	*p_buf-- = '\0';
+	for (i = 0; i < BITS_PER_SAMPLE; i++) {
+		if (i % 8 == 0)
+			*p_buf-- = ' ';
+
+		if ((sample & 1) ^ value)
+			*p_buf = '-';
+		else
+			*p_buf = '0' + value;
+		p_buf--;
+		sample >>= 1;
+	}
+
+	return buf;
+}
+
+
+int main(int argc, char *argv[])
+{
+	FILE *f = NULL;
+	char buf[64];
+	int fd = -1;;
+	uint32_t count;
+	uint32_t i = 0;
+
+	uint64_t mask;
+	uint64_t unchanged0s, unchanged1s;
+	int rc;
+
+	if (argc != 5) {
+		printf("Usage: %s inputfile outfile maxevents mask\n", argv[0]);
+		return 1;
+	}
+
+	f = fopen(argv[1], "r");
+	if (!f) {
+		printf("File %s cannot be opened for read\n", argv[1]);
+		return 1;
+	}
+
+	fd = open(argv[2], O_CREAT|O_WRONLY|O_EXCL, 0777);
+	if (fd < 0) {
+		printf("File %s cannot be opened for write\n", argv[2]);
+		fclose(f);
+		return 1;
+	}
+
+	count = strtoul(argv[3], NULL, 10);
+	rc = hextolong(argv[4], &mask);
+
+	if (rc) {
+		printf("Mask value is incorrect [%s], use up to 16 hexadecimal characters", argv[4]);
+		return 1;
+	}
+
+	if (bitcount(mask) > 8) {
+		printf("SP800-90B tool only supports up to 8 bits. Check the mask value");
+		return 1;
+	}
+
+	unchanged0s = 0;
+	unchanged1s = ~0;
+
+	while (fgets(buf, sizeof(buf), f)) {
+		uint64_t sample;
+		unsigned char var;
+		char *saveptr = NULL;
+	 	char *res = NULL;
+
+		i++;
+
+#if defined(_MSC_VER)
+		res = strtok_s(buf, " ", &saveptr);
+#else
+		res = strtok_r(buf, " ", &saveptr);
+#endif
+		if (!res) {
+			printf("strtok_r/s error (%s)\n", buf);
+			return 1;
+		}
+
+		sample = strtoul(res, NULL, 10);
+		unchanged0s |= sample;
+		unchanged1s &= sample;
+
+		var = extract(sample, mask);
+		rc = write(fd, &var, sizeof(var));
+		if (rc != sizeof(var)) {
+			printf("write error\n");
+			return 1;
+		}
+
+		if (i >= count)
+			break;
+	}
+
+	printf("Processed %d items from %s samples with mask [0x%016llx] significant bits [%d]\n", i, argv[0], (unsigned long long)mask, bitcount(mask));
+
+	printf("Constant 0s in sample: \n%s\n", printbits(unchanged0s, 0));
+	printf("Constant 1s in sample: \n%s\n", printbits(unchanged1s, 1));
+
+	fclose(f);
+	close(fd);
+	return 0;
+}
diff --git a/tests/raw-entropy/validation-restart/processdata.sh b/tests/raw-entropy/validation-restart/processdata.sh
new file mode 100755
index 00000000000..5af235e7f5f
--- /dev/null
+++ b/tests/raw-entropy/validation-restart/processdata.sh
@@ -0,0 +1,26 @@
+#!/bin/bash
+#
+# Process the entropy data
+
+############################################################
+# Configuration values                                     #
+############################################################
+
+# point to the directory that contains the results from the entropy collection
+ENTROPYDATA_DIR=${ENTROPYDATA_DIR:-"../results-measurements"}
+
+# this is where the resulting data and the entropy analysis will be stored
+RESULTS_DIR=${RESULTS_DIR:-"../results-analysis-restart"}
+
+if [ -n "$RESULTS_DIR" ]
+then
+	BUILD_EXTRACT="no"
+fi
+
+NONIID_DATA="$ENTROPYDATA_DIR/jent-raw-noise-restart*.data"
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+. ./processdata_helper.sh
diff --git a/tests/raw-entropy/validation-restart/processdata_helper.sh b/tests/raw-entropy/validation-restart/processdata_helper.sh
new file mode 100755
index 00000000000..6007f659d00
--- /dev/null
+++ b/tests/raw-entropy/validation-restart/processdata_helper.sh
@@ -0,0 +1,159 @@
+#!/bin/bash
+#
+# Process the entropy data
+
+if [ -z "$NONIID_DATA" ]
+then
+	echo "This script cannot be called by itself."
+	exit 1
+fi
+
+############################################################
+# Configuration values                                     #
+############################################################
+
+# location of log file
+LOGFILE="$RESULTS_DIR/processdata.log"
+
+# point to the min entropy tool
+EATOOL="../../SP800-90B_EntropyAssessment/cpp/ea_restart"
+
+# specify if you want to compile the extractlsb program in this script
+BUILD_EXTRACT=${BUILD_EXTRACT:-"yes"}
+
+# specify the list of significant bits and length that you want to analize.
+# Indicate first the mask in hexa format and then the number of
+# bits separated by a colon.
+# The tool generates one set of var and single data files, and the EA results
+# for each element.
+# The mask can have a maximum of 8 bits on, the EA tool only manages samples
+# up to one byte.
+
+# List of masks usually analyzed (4 and 8 LSB)
+#MASK_LIST="0F:4 FF:8"
+MASK_LIST="FF:8"
+
+# List used for ARM Cortext A9 and A7 processors
+#MASK_LIST="FF:4,8 7F8:4,8"
+
+# Maximum number of entries to be extracted from the original file
+MAX_EVENTS=1000000
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+#############################
+# Preparation
+#############################
+INPUTCONSOLIDATED="$RESULTS_DIR/jent-raw-noise-restart-consolidated.data"
+
+EXTRACT="extractlsb"
+CFILE="extractlsb.c"
+
+if [ ! -d $ENTROPYDATA_DIR ]
+then
+	echo "Directory with raw entropy data $ENTROPYDATA_DIR is missing"
+	exit 1
+fi
+
+if [ ! -d $RESULTS_DIR ]
+then
+	mkdir $RESULTS_DIR
+	if [ $? -ne 0 ]
+	then
+		echo "Directory for results $RESULTS_DIR cannot be created"
+		exit 1
+	fi
+fi
+
+if [ ! -f $EA_TOOL ]
+then
+	echo "ERROR: Path of Entropy Data tool $EA_TOOL is missing"
+	exit 1
+fi
+
+
+trap "if [ "$BUILD_EXTRACT" = "yes" ]; then make clean; fi" 0 1 2 3 15
+
+rm -f $EXEC
+if [ "$BUILD_EXTRACT" = "yes" ]
+then
+	echo "Building $EXTRACT ..."
+	make clean
+	make
+fi
+
+if [ ! -x $EXTRACT ]
+then
+	echo "ERROR: Cannot execute $EXTRACT program"
+	exit 1
+fi
+
+#############################
+# Actual data processing
+#############################
+#
+# Step 1: Concatenate all individual restart files into single file
+#
+rm -f $INPUTCONSOLIDATED
+for i in $NONIID_DATA
+do
+	echo "Process recorded entropy data $i"
+
+	cat $i >> $INPUTCONSOLIDATED
+done
+
+#
+# Step 2: extract data
+#
+for file in $INPUTCONSOLIDATED
+do
+	filepath=$RESULTS_DIR/`basename ${file%%.data}`
+	echo "Converting recorded entropy data $file into different bit output" | tee -a $LOGFILE
+
+	for item in $MASK_LIST
+	do
+		mask=${item%:*}
+		bits=${item#*:}
+
+		./$EXTRACT $file $filepath.${mask}bitout.data $MAX_EVENTS $mask 2>&1 | tee -a $LOGFILE
+	done
+done
+
+#
+# Step 3: Calculate SP800-90B
+#
+# Just like in step 2, we calculate the entropy column-wise
+#
+
+echo "" | tee -a $LOGFILE
+echo "Extraction finished. Now analyzing entropy for noise source ..." | tee -a $LOGFILE
+echo "" | tee -a $LOGFILE
+
+for file in $INPUTCONSOLIDATED
+do
+	filepath=$RESULTS_DIR/`basename ${file%%.data}`
+
+	for item in $MASK_LIST
+	do
+		mask=${item%:*}
+		bits_field=${item#*:}
+		bits_list=`echo $bits_field | sed -e "s/,/ /g"`
+
+		infile=$filepath.${mask}bitout.data
+
+		for bits in $bits_list
+		do
+			outfile=${filepath}.minentropy_${mask}_${bits}bits.txt
+			inprocess_file=$outfile
+			if [ ! -f $outfile ]
+			then
+				echo "Analyzing entropy for $infile ${bits}-bit single" | tee -a $LOGFILE
+				$EATOOL -n -v $infile ${bits} 0.333 > $outfile
+			else
+				echo "File $outfile already generated"
+			fi
+		done
+	done
+done
diff --git a/tests/raw-entropy/validation-restart/processdata_ntg1.sh b/tests/raw-entropy/validation-restart/processdata_ntg1.sh
new file mode 100755
index 00000000000..32dc3b33d7b
--- /dev/null
+++ b/tests/raw-entropy/validation-restart/processdata_ntg1.sh
@@ -0,0 +1,55 @@
+#!/bin/sh
+#
+# Process the entropy data
+
+############################################################
+# Configuration values common                              #
+############################################################
+
+# point to the directory that contains the results from the entropy collection
+ENTROPYDATA_DIR=${ENTROPYDATA_DIR:-"../results-measurements"}
+
+# this is where the resulting data and the entropy analysis will be stored
+RESULTS_DIR="../results-analysis-restart"
+
+NONIID_DATA="$ENTROPYDATA_DIR/jent-raw-noise-restart*.data"
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+. ./processdata_helper.sh
+
+############################################################
+# Configuration values hash loop                           #
+############################################################
+
+# this is where the resulting data and the entropy analysis will be stored
+RESULTS_DIR="../results-analysis-hashloop-restart"
+
+BUILD_EXTRACT="no"
+
+NONIID_DATA="$ENTROPYDATA_DIR/jent-raw-noise-hashloop-restart*.data"
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+. ./processdata_helper.sh
+
+############################################################
+# Configuration values memory access loop                  #
+############################################################
+
+# this is where the resulting data and the entropy analysis will be stored
+RESULTS_DIR="../results-analysis-memaccloop-restart"
+
+BUILD_EXTRACT="no"
+
+NONIID_DATA="$ENTROPYDATA_DIR/jent-raw-noise-memaccloop-restart*.data"
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+. ./processdata_helper.sh
diff --git a/tests/raw-entropy/validation-runtime/CMakeLists.txt b/tests/raw-entropy/validation-runtime/CMakeLists.txt
new file mode 100644
index 00000000000..091c61cb1df
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/CMakeLists.txt
@@ -0,0 +1,4 @@
+set(CMAKE_C_STANDARD 11)
+
+add_executable(extractlsb extractlsb.c)
+install(TARGETS extractlsb)
diff --git a/tests/raw-entropy/validation-runtime/Makefile b/tests/raw-entropy/validation-runtime/Makefile
new file mode 100644
index 00000000000..0b877617943
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/Makefile
@@ -0,0 +1,31 @@
+# Compile Noise Source as user space application
+
+CC ?= gcc
+override CFLAGS +=-pedantic -Wall -Wextra -O2
+
+program_NAME := extractlsb
+#program_C_SRCS := $(wildcard *.c)
+program_C_SRCS := extractlsb.c
+program_C_OBJS := ${program_C_SRCS:.c=.o}
+program_OBJS := $(program_C_OBJS)
+
+program_INCLUDE_DIRS :=
+program_LIBRARY_DIRS :=
+program_LIBRARIES := rt
+
+CPPFLAGS += $(foreach includedir,$(program_INCLUDE_DIRS),-I$(includedir))
+LDFLAGS += $(foreach librarydir,$(program_LIBRARY_DIRS),-L$(librarydir))
+LDFLAGS += $(foreach library,$(program_LIBRARIES),-l$(library))
+
+.PHONY: all clean distclean
+
+all: $(program_NAME)
+
+$(program_NAME): $(program_OBJS)
+	$(CC) $(program_OBJS) -o $(program_NAME) $(LDFLAGS)
+
+clean:
+	@- $(RM) $(program_NAME)
+	@- $(RM) $(program_OBJS)
+
+distclean: clean
diff --git a/tests/raw-entropy/validation-runtime/README.md b/tests/raw-entropy/validation-runtime/README.md
new file mode 100644
index 00000000000..99944f22b73
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/README.md
@@ -0,0 +1,248 @@
+# Validation of Raw Entropy Data
+
+This tool is used to calculate the minimum entropy values
+compliant to SP800-90B for the gathered data.
+
+The validation operation of the raw entropy data is invoked with the
+processdata.sh script.
+
+The sampling data from the recording operation must be post-processed. This is
+because you need to determine which part of the sample elements contain the
+high-resolution part of the time delta provided by the Jitter RNG. Usually,
+this occurs in the 4 to 8 least significant bits of the sample element, but it
+may vary depending on the processor.
+
+The first step is performed by the extractlsb program, which reads the input
+data, extracts the significant bits from each sample item (using a mask that
+you provide) and split it in two bit stream files, one containing the var
+sample, and the other the single sample.
+
+In the second step, the binary data streams are processed with the SP800-90B
+entropy assessment tool, which calculates the min entropy.
+
+The resulting minimum entropy for each data stream is provided in the
+*.minentropy file. The log file contains a summary of the steps performed and
+the output of the extractlsb program.
+
+
+## Prerequisites
+
+To execute the testing, you need:
+
+	* NIST SP800-90B tool from:
+		https://github.com/usnistgov/SP800-90B_EntropyAssessment
+
+	* Obtain the sample data recorded on the target platforms
+
+	* Configure processdata.sh with proper parameter values
+
+
+### Parameters of processdata.sh
+
+ENTROPYDATA_DIR: Location of the sample data files (with .data extension)
+
+RESULTS_DIR: Location for the interim data bit streams (var and single),
+and results.
+
+LOGFILE: Name of the log file. The default is $RESULTS_DIR/processdata.log.
+
+EATOOL: Path of the python program used from the Entropy Assessment tool
+(usually, noniid_main.py).
+
+BUILD_EXTRACT: Indicates whether the script will build the extractlsb program.
+The default is "yes".
+
+MASK_LIST: Indicates the extraction method from each sample item. You can
+indicate one or more methods; the script will generate one bit stream data
+file set (var and single) for each extraction method. See below for a more
+detailed explanation.
+
+MAX_EVENTS: the size of the sample that will be extracted from the sample data.
+The default is 100000 (a 1% of the size of the sample file specified in the
+ROUNDS define macro). Notice that the minimum value suggested by SP800-90B is
+1000000, so you'll have to increase the default value (notice that this
+severily impacts in the performance and memory requirements of the python tool).
+
+
+### Extraction method
+
+Although the samples elements collected from the JitterRNG (time deltas) have
+a size 64 bits, the entropy will likely be provided on the high resolution
+part, which is usually the least significant bits.
+
+Also, the python script that performs the SP800-90B entropy analysis has two
+limitations:
+
+	* although the SP800-90B standard allows alphabets of any size, the
+	  script only processes alphabets up to 8 bits.
+
+	* the script expects each sample to be contained in one byte.
+  	  Therefore, if you want to use only the 4 LSB of each sample item,
+	  you'll need to generate one byte per each 4-bit symbol.
+
+You need to analyze the sample and determine which bit positions provide
+the high-resolution time deltas that will feed the entropy analysis.
+
+Usually, you can assume that the high-resolution time delta is represented
+in the least significant 4 or 8 bits. So you specify the MASK_LIST parameter
+as follows:
+
+	MASK_LIST="0F:4 FF:8"
+
+This parameter value means the following:
+
+	* There will be two extractions methods for each data set.
+
+	* The first method takes the 4 LSB from each sample item, generates
+	  one byte per sample item, and uses a 4-bit alphabet for analyzing
+	  entropy.
+
+	* The second method takes the 8 LSB from each sample item, generates
+	  one byte per item, and uses an 8-bit alphabet for analyzing entropy.
+
+The parameter is a list of extraction methods. Each extraction method is
+represented by two fields separated by a colon:
+
+	* A mask in hexadecimal format, that indicates which bits are
+	  significant. If the bit is on in a given position, this bit will be
+	  considered to form the final byte. Otherwise, it'll be discarded.
+	  For instance, a mask of "F8" means that the 3 LSB will be discarded,
+	  and the bits 4 to 8 will be used; a mask of "7F8", means that the
+	  3 LSB will be discarded, and bits 4 to 10 will be used. The bit
+	  values are shifted so all bit positions in the final byte are used.
+
+	* The second value is the alphabet size in bits. This is redundant but
+	  required to avoid complex calculations in bash.
+
+You can start with the default values, and then refine your extraction methods
+if necessary. You may find that the LSB of the samples do not provide entropy,
+then use a different mask to discard them.
+
+The output of the extractlsb program can be used to detect this scenarios. The
+program shows a summary of the extraction, indicating the bit positions that
+have not changed in any of the samples. For example, this is the output of
+the extraction program.
+
+Processed 1000000 items from ./extractlsb samples with
+mask [0x00000000000000ff] significant bits [8]
+
+Constant 0s in var sample:
+00000000 00000000 00000000 00000000 --000-00 0---0--- -------- -----000
+
+Constant 1s in var sample:
+-------- -------- -------- -------- -------- -------- -------- --------
+
+Constant 0s in single sample:
+00000000 00000000 00000000 00000000 --000-00 0--00--- -------- -----000
+
+Constant 1s in single sample:
+-------- -------- -------- -------- -------- -------- -------- --------
+
+You can see here that the 3 LSB of both samples (var and single) always
+show zeroes (the minus means that this position is variable). There you can
+easily determine which positions you should consider. In this particular
+case, you should use a mask of "78:4" and "7F8:8" to analyze the samples
+with 4-bit and 8-bit alphabets, discarding the 3 LSB.
+
+
+## Conclusion
+
+The conclusion you have to draw is the following: To generate a 64 bit block,
+the Jitter RNG obtains 64 time deltas (one time delta per bit at least, unless
+the Jitter RNG performs oversampling). So, if you obtain a result that the
+minimum entropy is more than 1 bit of entropy (per time delta), the one block
+of 64 data bits is believed to have (close to) 64 bits of entropy. Otherwise it
+will have relatively less entropy.
+
+Please note that the minimum collision entropy value for 8 bits may be smaller
+than the 4 bit values due to the inclusion of leading zeros. This, however is
+a data processing problem that should be considered when drawing conclusions.
+One can see the effect of these leading zeros by compressing the 4 bit and
+8 bit data streams. Whereas the 4 bit data stream may not be compressable,
+the 8 bit data stream may be compressed
+
+This may also occur when the least significant bits in the time delta do not
+change.  You need to refine the extraction method to reach to the right
+calculation.
+
+
+# Example Assessment of Results
+
+The file foldtime.O0 contains test results for the non-optimized binary code 
+that is the basis for the Jitter RNG. To understand what it shows, we have to 
+understand what the Jitter RNG really does: it simply measures the execution 
+time of a fixed code fragment. The test does the same, i.e. it measures what 
+the Jitter RNG would measure. Each time delta is simply recorded.
+
+Each time delta is expected to contribute entropy to the entropy pool. But how 
+much? We can use the SP800-90B tool set provided by NIST at [1]. This tool, 
+however, can only process input data with a window size of a few bits at most. 
+Thus, we take the 4 LSB of each time delta, hoping that they contain already 
+sufficient entropy. 
+
+Using the tool [1], we get the following output:
+
+Number of Binary Symbols: 4000000
+
+Symbol alphabet consists of 16 unique symbols
+
+Running non-IID tests...
+
+Running Most Common Value Estimate...
+        Most Common Value Estimate (bit string) = 0.997853 / 1 bit(s)
+
+Running Entropic Statistic Estimates (bit strings only)...
+        Collision Test Estimate (bit string) = 0.933346 / 1 bit(s)
+        Markov Test Estimate (bit string) = 0.999810 / 1 bit(s)
+        Compression Test Estimate (bit string) = 0.749885 / 1 bit(s)
+
+Running Tuple Estimates...
+        T-Tuple Test Estimate (bit string) = 0.927240 / 1 bit(s)
+        LRS Test Estimate (bit string) = 0.997939 / 1 bit(s)
+
+Running Predictor Estimates...
+        Multi Most Common in Window (MultiMCW) Prediction Test Estimate (bit string) = 0.998260 / 1 bit(s)
+        Lag Prediction Test Estimate (bit string) = 0.998753 / 1 bit(s)
+        Multi Markov Model with Counting (MultiMMC) Prediction Test Estimate (bit string) = 0.998283 / 1 bit(s)
+        LZ78Y Prediction Test Estimate (bit string) = 0.999020 / 1 bit(s)
+
+h': 0.749885
+
+The last line is the key: it contains the minimum entropy in one bit of the 4 
+bit snapshot
+
+- we have 0.749885 bits of entropy per data bit
+
+- as we analyzed 4 bits of each time delta, we get 4 * 0.749885 = 2.99954 bits
+of entropy per four bit time delta
+
+- assuming the worst case that all other bits in the time delta have no 
+entropy, we have 2.99954 bits of entropy per time delta
+
+- the Jitter RNG gathers 64 time deltas for returning 64 bits of random data 
+and it uses an LFSR with a primitive and irreducible polynomial which is 
+entropy preserving. Thus, the Jitter RNG collected 64 * 2.99954 = 191.97056 bits
+of entropy for its 64 bit output.
+
+- as the Jitter RNG maintains a 64 bit entropy pool, its entropy content 
+cannot be larger than the pool itself. Thus, the entropy content in the pool 
+after collecting 64 time deltas is max(64 bits, 191.97056 bits) = 64 bits
+
+This implies that the Jitter RNG data has (close to) 64 bits of entropy per 
+data bit.
+
+Bottom line: When the Jitter RNG injects 64 bits of data into the Linux /dev/
+random via the IOCTL, it is appropriate that the entropy estimator increases 
+by 64 bits.
+
+Bottom line: From my perspective, I see no issue in using the Jitter RNG as a 
+noise source in your environments.
+
+
+Note, applying the Shannon-Entropy formula to the data, we will get much 
+higher entropy values.
+
+Note II: This assessment complies with the entropy assessments to be done for 
+a NIST FIP 140-2 validation compliant to FIPS 140-2 IG 7.15 
+
+[1] https://github.com/usnistgov/SP800-90B_EntropyAssessment
diff --git a/tests/raw-entropy/validation-runtime/analyze_options.sh b/tests/raw-entropy/validation-runtime/analyze_options.sh
new file mode 100755
index 00000000000..25d79e7dfae
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/analyze_options.sh
@@ -0,0 +1,116 @@
+#!/bin/sh
+#
+# Tool to validate the test results for various Jitter RNG memory settings
+#
+# This tool is only needed if you have insufficient entropy. See ../README.md
+# for details
+#
+
+RESULT="../results-runtime-multi"
+ENT_DIR="../results-measurements"
+RES_DIR="../results-analysis-runtime"
+NUM_CPU=1
+USED_CPUS=0
+
+trap "make clean" 0 1 2 3 15
+make clean
+make
+
+crunch_numbers() {
+	local source=$1
+	local target=$2
+
+	if [ $USED_CPUS -eq $NUM_CPU ]
+	then
+		# wait for all
+		wait
+		USED_CPUS=0
+	fi
+
+	if [ ! -d $target ]
+	then
+		USED_CPUS=$(($USED_CPUS+1))
+
+		( BUILD_EXTRACT="no" ENTROPYDATA_DIR=$source RESULTS_DIR=$target ./processdata.sh ) &
+	fi
+}
+
+linearmem_written=0
+calc() {
+	local crunch=$1
+
+	for memsize in 32768 65536 131072 262144 524288 1048576 2097152 4194304 8388608 16777216 33554432 67108864 134217728 268435456 536870912
+	do
+		for blocks in 64 128 256 512 1024 2048 4096 8192 16384
+		do
+			for blocksize in 32 64 128 256 512 1024 2048 4096 8192 16384
+			do
+				local target="$RES_DIR-${blocks}blocks-${blocksize}blocksize-${memsize}bytes"
+				local source="$ENT_DIR-${blocks}blocks-${blocksize}blocksize-${memsize}bytes"
+
+				if [ ! -d "$source" ]
+				then
+					continue
+				fi
+
+				if [ $linearmem_written -eq 0 ]
+				then
+					echo -e "Max memory size\tNumber of blocks\tBlocksize\tmin entropy" > $RESULT
+					linearmem_written=1
+				fi
+
+				if [ $crunch -eq 0 ]
+				then
+					ent=$(grep min $target/jent-raw-noise-0001.minentropy_FF_8bits.var.txt | cut -d ":" -f 2)
+					echo -e "$memsize\t$blocks\t$blocksize\t$ent" >> $RESULT
+				else
+					crunch_numbers $source $target
+				fi
+			done
+		done
+	done
+}
+
+randmem_written=0
+calc_randmem() {
+	local crunch=$1
+
+	for bits in 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26
+	do
+		local target="$RES_DIR-random_memaccess-${bits}bits"
+		local source="$ENT_DIR-random_memaccess-${bits}bits"
+
+		if [ ! -d "$source" ]
+		then
+			continue
+		fi
+
+		if [ $randmem_written -eq 0 ]
+		then
+			echo -e "Number of bits\tmin entropy" > $RESULT
+			randmem_written=1
+		fi
+
+		if [ $crunch -eq 0 ]
+		then
+			ent=$(grep min $target/jent-raw-noise-0001.minentropy_FF_8bits.var.txt | cut -d ":" -f 2)
+			echo -e "$bits\t$ent" >> $RESULT
+		else
+			crunch_numbers $source $target
+		fi
+	done
+}
+
+if [ -f /proc/cpuinfo ]
+then
+	NUM_CPU=$(cat /proc/cpuinfo  | grep processor | tail -n1 | cut -d":" -f 2)
+	NUM_CPU=$(($NUM_CPU+1))
+fi
+
+calc_randmem 1
+wait
+calc_randmem 0
+
+calc 1
+wait
+calc 0
diff --git a/tests/raw-entropy/validation-runtime/draw_graph_analyze_options.r b/tests/raw-entropy/validation-runtime/draw_graph_analyze_options.r
new file mode 100644
index 00000000000..0904ecd4271
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/draw_graph_analyze_options.r
@@ -0,0 +1,41 @@
+# Plot data from IRQ duration table
+#
+# 1. create results-runtime-multi with analyze_options.sh:
+#
+# $ cat results-runtime-multi
+# Number of bits  min entropy
+# 10       0.406505
+# 11       0.445082
+# 12       0.402972
+# 13       0.459021
+# 14       0.436911
+# 15       0.578995
+# 16       0.643272
+# 17       0.573532
+# 18       0.627915
+# 19       0.503923
+# 20       0.720609
+# 21       1.871527
+# 22       2.491569
+# 23       2.481533
+# 24       2.493987
+# 25       2.491303
+# 26       2.495017
+#
+# 2. Generate plot: Rscript --vanilla draw_graph_analyze_options.r results-runtime-multi
+#
+
+args <- commandArgs(trailingOnly = TRUE)
+
+if (length(args) != 1) {
+	stop("Invoke with <input file>")
+}
+
+file <- args[1]
+
+data <- read.csv(file=file, header=TRUE, sep="\t")
+
+pdf("memory_access_times.pdf", width=8, height=5, pointsize=10)
+
+# print software
+plot(data[,1], data[,2], type="b", col="red", main="Memory Access Time Variations", pch=19, xlab="Memory size in powers of 2", ylab="SP800-90B Min Entropy", ylim=c(min(data[,2]), max(data[,2])))
diff --git a/tests/raw-entropy/validation-runtime/extractlsb.c b/tests/raw-entropy/validation-runtime/extractlsb.c
new file mode 100644
index 00000000000..26768de398c
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/extractlsb.c
@@ -0,0 +1,229 @@
+/*
+ * Copyright (C) 2019 - 2026, Stephan Mueller <smueller@chronox.de>
+ *
+ * License: see LICENSE file in root directory
+ *
+ * THIS SOFTWARE IS PROVIDED ``AS IS'' AND ANY EXPRESS OR IMPLIED
+ * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES
+ * OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE, ALL OF
+ * WHICH ARE HEREBY DISCLAIMED.  IN NO EVENT SHALL THE AUTHOR BE
+ * LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
+ * CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
+ * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR
+ * BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF
+ * LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+ * (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE
+ * USE OF THIS SOFTWARE, EVEN IF NOT ADVISED OF THE POSSIBILITY OF SUCH
+ * DAMAGE.
+ */
+
+/*
+ * The tool extracts the 4 or 8 LSB of the high-res time stamp and
+ * concatenates them to form a binary data stream.
+ *
+ */
+
+#include <sys/types.h>
+#include <sys/stat.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <stdint.h>
+#include <fcntl.h>
+#include <string.h>
+
+#ifdef _MSC_VER
+#include <io.h>
+#define open  _open
+#define close _close
+#else
+#include <unistd.h>
+#endif
+
+#define BITS_PER_SAMPLE 64
+
+/*
+	Extract bits from sample based on significant bit mask
+*/
+
+static unsigned char extract(uint64_t sample, uint64_t mask)
+{
+	unsigned char byte = 0;
+	int i, j = 0;
+
+	for (i = 0; i < BITS_PER_SAMPLE && mask; i++) {
+		if (mask & 1) {
+			byte |= (sample & 1) << j;
+			j++;
+		}
+		mask >>= 1;
+		sample >>= 1;
+	}
+	return (byte);
+}
+
+/*
+	Convert mask in hexadecimal format to binary
+*/
+
+static int hextolong(char *p_strmask, uint64_t *p_mask)
+{
+
+	uint64_t mask = 0;
+	int count = 0;
+
+	while (*p_strmask) {
+		count++;
+		mask <<= 4;
+
+		if ((*p_strmask >= '0') && (*p_strmask <= '9'))
+			mask |= *p_strmask - '0';
+		else if ((*p_strmask >= 'A') && (*p_strmask <= 'F'))
+			mask |= *p_strmask - 'A' + 10;
+		else if ((*p_strmask >= '0') && (*p_strmask <= '9'))
+			mask |= *p_strmask - 'a' + 10;
+		else
+			return -1;
+
+		p_strmask++;
+	}
+
+	if (count > 16)
+		return(-1);
+
+	*p_mask = mask;
+	return(0);
+}
+
+/*
+	Count the number of bits on
+*/
+
+static int bitcount(uint64_t mask)
+{
+	int i, j = 0;
+
+	for (i = 0; i < BITS_PER_SAMPLE && mask; i++) {
+		if (mask & 1) {
+			j++;
+		}
+		mask >>= 1;
+	}
+	return (j);
+}
+
+/*
+	Print 64 bits of long word masking with '-' those not matching value
+*/
+
+static char *printbits(uint64_t sample, int value)
+{
+	static char buf[BITS_PER_SAMPLE + 9];
+	char *p_buf = buf + sizeof(buf) - 1;
+	int i;
+	*p_buf-- = '\0';
+	for (i = 0; i < BITS_PER_SAMPLE; i++) {
+		if (i % 8 == 0)
+			*p_buf-- = ' ';
+
+		if ((sample & 1) ^ value)
+			*p_buf = '-';
+		else
+			*p_buf = '0' + value;
+		p_buf--;
+		sample >>= 1;
+	}
+
+	return buf;
+}
+
+
+int main(int argc, char *argv[])
+{
+	FILE *f = NULL;
+	char buf[64];
+	int fd = -1;
+	uint32_t count;
+	uint32_t i = 0;
+
+	uint64_t mask;
+	uint64_t unchanged0s, unchanged1s;
+	int rc;
+
+	if (argc != 5) {
+		printf("Usage: %s inputfile outfile maxevents mask\n", argv[0]);
+		return 1;
+	}
+
+	f = fopen(argv[1], "r");
+	if (!f) {
+		printf("File %s cannot be opened for read\n", argv[1]);
+		return 1;
+	}
+
+	fd = open(argv[2], O_CREAT|O_WRONLY|O_EXCL, 0777);
+	if (fd < 0) {
+		printf("File %s cannot be opened for write\n", argv[2]);
+		fclose(f);
+		close(fd);
+		return 1;
+	}
+
+	count = strtoul(argv[3], NULL, 10);
+	rc = hextolong(argv[4], &mask);
+
+	if (rc) {
+		printf("Mask value is incorrect [%s], use up to 16 hexadecimal characters", argv[4]);
+		return 1;
+	}
+
+	if (bitcount(mask) > 8) {
+		printf("SP800-90B tool only supports up to 8 bits. Check the mask value");
+		return 1;
+	}
+
+	unchanged0s = 0;
+	unchanged1s = ~0;
+
+	while (fgets(buf, sizeof(buf), f)) {
+		uint64_t sample;
+		unsigned char var;
+		char *saveptr = NULL;
+	 	char *res = NULL;
+
+		i++;
+
+#if defined(_MSC_VER)
+		res = strtok_s(buf, " ", &saveptr);
+#else
+		res = strtok_r(buf, " ", &saveptr);
+#endif
+		if (!res) {
+			printf("strtok_r/s error\n");
+			return 1;
+		}
+
+		sample = strtoul(res, NULL, 10);
+		unchanged0s |= sample;
+		unchanged1s &= sample;
+
+		var = extract(sample, mask);
+		rc = write(fd, &var, sizeof(var));
+		if (rc != sizeof(var)) {
+			printf("write error\n");
+			return 1;
+		}
+
+		if (i >= count)
+			break;
+	}
+
+	printf("Processed %d items from %s samples with mask [0x%016llx] significant bits [%d]\n", i, argv[0], (unsigned long long)mask, bitcount(mask));
+
+	printf("Constant 0s in sample: \n%s\n", printbits(unchanged0s, 0));
+	printf("Constant 1s in sample: \n%s\n", printbits(unchanged1s, 1));
+
+	fclose(f);
+	close(fd);
+	return 0;
+}
diff --git a/tests/raw-entropy/validation-runtime/processdata.sh b/tests/raw-entropy/validation-runtime/processdata.sh
new file mode 100755
index 00000000000..d91a2ef8439
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/processdata.sh
@@ -0,0 +1,23 @@
+#!/bin/bash
+#
+# Process the entropy data
+
+############################################################
+# Configuration values                                     #
+############################################################
+
+ENTROPYDATA_DIR=$1
+RESULTS_DIR=$2
+
+if [ -n "$RESULTS_DIR" ]
+then
+	BUILD_EXTRACT="no"
+fi
+
+NONIID_DATA="jent-raw-noise-0001.data"
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+. ./processdata_helper.sh
diff --git a/tests/raw-entropy/validation-runtime/processdata_hashloop.r b/tests/raw-entropy/validation-runtime/processdata_hashloop.r
new file mode 100644
index 00000000000..d57ffb23457
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/processdata_hashloop.r
@@ -0,0 +1,55 @@
+#
+# R script for visualizing the entropy rates from the memory access
+#
+
+# Load the file created by processdata_hashloop.sh
+args <- commandArgs(trailingOnly = TRUE)
+
+if (length(args) != 1) {
+	stop("Invoke with <input file>")
+}
+
+src <- args[1]
+out <- args[1]
+
+deterministic <- scan(src, sep=",", nlines=1, what=numeric())
+min_deterministic <- scan(src, sep=",", nlines=1, skip=1, what=numeric())
+min_pairs_deterministic <- scan(src, sep=",", nlines=1, skip=2, what=numeric())
+min_triple_deterministic <- scan(src, sep=",", nlines=1, skip=3, what=numeric())
+
+x <- c(1:length(deterministic))
+coln <- c("Hash Loop (90B Entropy)", "Hash Loop (Min Entropy)", "Hash Loop (Min Entropy Pairs)", "Hash Loop (Min Entropy Triplets)")
+
+# update if JENT_HASH_LOOP_INIT is modified
+rown <- c("3", "6", "12", "24", "48", "96", "192", "384")
+
+# Print out the matrix of data
+rawdata <- matrix(c(deterministic, min_deterministic, min_pairs_deterministic, min_triple_deterministic), ncol=4,
+		  dimnames = list(rown, coln))
+filename <- sprintf("%s.txt", out)
+sink(filename)
+print(rawdata)
+sink()
+
+# Draw the matrix of data
+filename <- sprintf("%s.pdf", out)
+pdf(filename, width=8, height=5, pointsize=10)
+
+plot(x, deterministic, xlim=c(1,8), ylim=c(0, 8),
+	xaxt="n",
+	main='Hash Loop Entropy Rate',
+	xlab="Hash Loop Iteration Count",
+	ylab="Entropy Rate [bits/time delta]", type="b")
+
+lines(x, deterministic, type = "b", col = "red")
+lines(x, min_deterministic, type = "b", col = "blue")
+lines(x, min_pairs_deterministic, type = "b", col = "cyan")
+lines(x, min_triple_deterministic, type = "b", col = "orange")
+
+axis(1, at=x, labels=rown)
+
+legend("topleft", legend = c(coln),
+       col = c("red", "blue", "cyan", "orange"),
+       lty = 1)
+
+dev.off()
diff --git a/tests/raw-entropy/validation-runtime/processdata_hashloop.sh b/tests/raw-entropy/validation-runtime/processdata_hashloop.sh
new file mode 100755
index 00000000000..834ae99fa4b
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/processdata_hashloop.sh
@@ -0,0 +1,71 @@
+#!/bin/sh
+#
+# Process the entropy data
+
+############################################################
+# Configuration values                                     #
+############################################################
+
+ENTROPYDATA_DIR=$1
+RESULTS_DIR=$2
+
+if [ -n "$RESULTS_DIR" ]
+then
+	BUILD_EXTRACT="no"
+fi
+
+ENTROPYDATA_DIR=${ENTROPYDATA_DIR:-"../results-measurements"}
+RESULTS_DIR=${RESULTS_DIR:-"../results-analysis-runtime"}
+
+NONIID_DATA="$(for i in $ENTROPYDATA_DIR/jent*; do basename $i; done)"
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+. ./processdata_helper.sh
+
+size=0
+deterministic=""
+min_deterministic=""
+min_pair_deterministic=""
+min_triple_deterministic=""
+while [ $size -le 7 ]
+do
+	det=$(grep H_original $RESULTS_DIR/jent-raw-noise_hashloop_${size}-0001.minentropy_FF_8bits.txt | grep min | cut -f2 -d":")
+
+	tmp_det=$(Rscript --vanilla processdata_minentropy.r $ENTROPYDATA_DIR/jent-raw-noise_hashloop_${size}-0001.data 2>/dev/null| cut -d " " -f 2)
+
+	min_det=$(echo $tmp_det | cut -d " " -f 1)
+
+	min_pair_det=$(echo $tmp_det | cut -d " " -f 2)
+
+	min_triple_det=$(echo $tmp_det | cut -d " " -f 3)
+
+	if [ $size -eq 0 ]
+	then
+		deterministic="$det"
+
+		min_deterministic="$min_det"
+
+		min_pair_deterministic="$min_pair_det"
+
+		min_triple_deterministic="$min_triple_det"
+	else
+		deterministic="$deterministic, $det"
+
+		min_deterministic="$min_deterministic, $min_det"
+
+		min_pair_deterministic="$min_pair_deterministic, $min_pair_det"
+
+		min_triple_deterministic="$min_triple_deterministic, $min_triple_det"
+	fi
+
+	size=$((size+1))
+done
+
+echo $deterministic > $RESULTS_DIR/minentropy_collected_hashloop
+echo $min_deterministic >> $RESULTS_DIR/minentropy_collected_hashloop
+echo $min_pair_deterministic >> $RESULTS_DIR/minentropy_collected_hashloop
+echo $min_triple_deterministic >> $RESULTS_DIR/minentropy_collected_hashloop
+Rscript --vanilla processdata_hashloop.r $RESULTS_DIR/minentropy_collected_hashloop
diff --git a/tests/raw-entropy/validation-runtime/processdata_helper.sh b/tests/raw-entropy/validation-runtime/processdata_helper.sh
new file mode 100644
index 00000000000..d4879daa65e
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/processdata_helper.sh
@@ -0,0 +1,145 @@
+#!/bin/bash
+#
+# Process the entropy data
+
+if [ -z "$NONIID_DATA" ]
+then
+	echo "This script cannot be called by itself."
+	exit 1
+fi
+
+############################################################
+# Configuration values                                     #
+############################################################
+
+# point to the directory that contains the results from the entropy collection
+ENTROPYDATA_DIR=${ENTROPYDATA_DIR:-"../results-measurements"}
+
+# this is where the resulting data and the entropy analysis will be stored
+RESULTS_DIR=${RESULTS_DIR:-"../results-analysis-runtime"}
+
+# location of log file
+LOGFILE="$RESULTS_DIR/processdata.log"
+
+# point to the min entropy tool
+EATOOL_NONIID=${EATOOL_NONIID:-"../../SP800-90B_EntropyAssessment/cpp/ea_non_iid"}
+
+# specify if you want to compile the extractlsb program in this script
+BUILD_EXTRACT=${BUILD_EXTRACT:-"yes"}
+
+# specify the list of significant bits and length that you want to analize. 
+# Indicate first the mask in hexa format and then the number of 
+# bits separated by a colon. 
+# The tool generates one set of var and single data files, and the EA results 
+# for each element. 
+# The mask can have a maximum of 8 bits on, the EA tool only manages samples 
+# up to one byte.
+
+# List of masks usually analyzed (4 and 8 LSB) 
+MASK_LIST="FF:8"
+#MASK_LIST="0F:4 FF:8"
+
+# List used for ARM Cortext A9 and A7 processors
+#MASK_LIST="FF:4,8 7F8:4,8"
+
+# Maximum number of entries to be extracted from the original file
+MAX_EVENTS=1000000
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+EXTRACT=${EXTRACT:-"./extractlsb"}
+CFILE="extractlsb.c"
+
+if [ ! -d $ENTROPYDATA_DIR ]
+then
+	echo "ERROR: Directory with raw entropy data $ENTROPYDATA_DIR is missing"
+	exit 1
+fi
+
+if [ ! -d $RESULTS_DIR ]
+then
+	mkdir $RESULTS_DIR
+	if [ $? -ne 0 ]
+	then
+		echo "ERROR: Directory with raw entropy data $RESULTS_DIR could not be created"
+		exit 1
+	fi
+fi
+
+if [ ! -f $EA_TOOL ]
+then
+	echo "ERROR: Path of Entropy Data tool $EA_TOOL is missing"
+	exit 1
+fi
+
+
+rm -f $RESULTS_DIR/*.txt $RESULTS_DIR/*.data  $RESULTS_DIR/*.log
+
+trap "if [ "$BUILD_EXTRACT" = "yes" ]; then make clean; fi" 0 1 2 3 15
+
+
+if [ "$BUILD_EXTRACT" = "yes" ]
+then
+	echo "Building $EXTRACT ..."
+	make clean
+	make
+else
+	make
+fi
+
+if [ ! -x $EXTRACT ] 
+then
+	echo "ERROR: Cannot execute $EXTRACT program"
+	exit 1
+fi
+
+for file in $NONIID_DATA
+do
+	file="$ENTROPYDATA_DIR/$file"
+	filepath=$RESULTS_DIR/`basename ${file%%.data}`
+	echo "Converting recorded entropy data $file into different bit output" | tee -a $LOGFILE
+
+	for item in $MASK_LIST
+	do
+		mask=${item%:*}
+		bits=${item#*:}
+
+		$EXTRACT $file $filepath.${mask}bitout.data $MAX_EVENTS $mask 2>&1 | tee -a $LOGFILE
+
+	done
+done
+
+echo "" | tee -a $LOGFILE
+echo "Extraction finished. Now analyzing entropy for noise source ..." | tee -a $LOGFILE
+echo "" | tee -a $LOGFILE
+ 
+for file in $NONIID_DATA
+do
+	file="$ENTROPYDATA_DIR/$file"
+	filepath=$RESULTS_DIR/`basename ${file%%.data}`
+
+	for item in $MASK_LIST
+	do
+		mask=${item%:*}
+		bits_field=${item#*:}
+		bits_list=`echo $bits_field | sed -e "s/,/ /g"`
+
+		infile=$filepath.${mask}bitout.data
+
+		for bits in $bits_list
+		do	
+			outfile=${filepath}.minentropy_${mask}_${bits}bits.txt
+			inprocess_file=$outfile
+			if [ ! -f $outfile ]
+			then
+				echo "Analyzing entropy for $infile ${bits}-bit" | tee -a $LOGFILE
+				#python -u $EATOOL_NONIID -v $infilesingle $bits > $outfile
+				$EATOOL_NONIID -i -a -v $infile ${bits} > $outfile
+			else
+				echo "File $outfile already generated"
+			fi
+		done
+	done
+done
diff --git a/tests/raw-entropy/validation-runtime/processdata_memloop.r b/tests/raw-entropy/validation-runtime/processdata_memloop.r
new file mode 100644
index 00000000000..84865253115
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/processdata_memloop.r
@@ -0,0 +1,67 @@
+#
+# R script for visualizing the entropy rates from the memory access
+#
+
+# Data to be modified: provide the cache size here in bytes
+L1 <- 48 * 1024
+L2 <- 2 * 1024 * 1024
+L3 <- 24 * 1024 * 1024
+
+# Load the file created by processdata_memloop.sh
+args <- commandArgs(trailingOnly = TRUE)
+
+if (length(args) != 1) {
+	stop("Invoke with <input file>")
+}
+
+src <- args[1]
+out <- args[1]
+
+deterministic <- scan(src, sep=",", nlines=1, what=numeric())
+min_deterministic <- scan(src, sep=",", nlines=1, skip=1, what=numeric())
+min_pairs_deterministic <- scan(src, sep=",", nlines=1, skip=2, what=numeric())
+min_triple_deterministic <- scan(src, sep=",", nlines=1, skip=3, what=numeric())
+
+x <- c(1:length(deterministic))
+coln <- c("Deterministic Memory Access (90B Entropy)", "Deterministic Memory Access (Min Entropy)", "Deterministic Memory Access (Min Entropy Pairs)", "Deterministic Memory Access (Min Entropy Triplets)")
+rown <- c("1kB", "2kB", "4kB", "8kB", "16kB", "32kB", "64kB", "128kB", "256kB", "512kB",
+	  "1MB", "2MB", "4MB", "8MB", "16MB", "32MB", "64MB", "128MB", "256MB", "512MB")
+
+# Print out the matrix of data
+rawdata <- matrix(c(deterministic, min_deterministic, min_pairs_deterministic, min_triple_deterministic), ncol=4,
+		  dimnames = list(rown, coln))
+filename <- sprintf("%s.txt", out)
+sink(filename)
+print(rawdata)
+sink()
+
+# Draw the matrix of data
+filename <- sprintf("%s.pdf", out)
+pdf(filename, width=8, height=5, pointsize=10)
+
+plot(x, deterministic, xlim=c(1,20), ylim=c(0, 8),
+	xaxt="n",
+	main='Memory Access Entropy Rate',
+	xlab="Memory Size",
+	ylab="Entropy Rate [bits/time delta]", type="b")
+
+lines(x, deterministic, type = "b", col = "red")
+lines(x, min_deterministic, type = "b", col = "blue")
+lines(x, min_pairs_deterministic, type = "b", col = "cyan")
+lines(x, min_triple_deterministic, type = "b", col = "orange")
+
+axis(1, at=x, labels=rown)
+
+# Calculate the offsets for the caches: log2(cachesize) - 9
+# because 1kB starts at x-Axis value 1
+abline(v=log2(L1) - 9, col = "green", lwd = 1)
+# L2 boundary = L2 + L1
+abline(v=log2(L2 + L1) - 9, col = "green", lwd = 1)
+# L3 boundary = L3 + L2 + L1
+abline(v=log2(L3 + L2 + L1) - 9, col = "green", lwd = 1)
+
+legend("topleft", legend = c(coln, "L1 / L2 / L3 Cache Boundaries"),
+       col = c("red", "blue", "cyan", "orange", "green"),
+       lty = 1)
+
+dev.off()
diff --git a/tests/raw-entropy/validation-runtime/processdata_memloop.sh b/tests/raw-entropy/validation-runtime/processdata_memloop.sh
new file mode 100755
index 00000000000..22de21961ac
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/processdata_memloop.sh
@@ -0,0 +1,71 @@
+#!/bin/sh
+#
+# Process the entropy data
+
+############################################################
+# Configuration values                                     #
+############################################################
+
+ENTROPYDATA_DIR=$1
+RESULTS_DIR=$2
+
+if [ -n "$RESULTS_DIR" ]
+then
+	BUILD_EXTRACT="no"
+fi
+
+ENTROPYDATA_DIR=${ENTROPYDATA_DIR:-"../results-measurements"}
+RESULTS_DIR=${RESULTS_DIR:-"../results-analysis-runtime"}
+
+NONIID_DATA="$(for i in $ENTROPYDATA_DIR/jent*; do basename $i; done)"
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+. ./processdata_helper.sh
+
+size=1
+deterministic=""
+min_deterministic=""
+min_pair_deterministic=""
+min_triple_deterministic=""
+while [ $size -le 20 ]
+do
+	det=$(grep H_original $RESULTS_DIR/jent-raw-noise_memaccloop_deterministic${size}-0001.minentropy_FF_8bits.txt | grep min | cut -f2 -d":")
+
+	tmp_det=$(Rscript --vanilla processdata_minentropy.r $ENTROPYDATA_DIR/jent-raw-noise_memaccloop_deterministic${size}-0001.data 2>/dev/null| cut -d " " -f 2)
+
+	min_det=$(echo $tmp_det | cut -d " " -f 1)
+
+	min_pair_det=$(echo $tmp_det | cut -d " " -f 2)
+
+	min_triple_det=$(echo $tmp_det | cut -d " " -f 3)
+
+	if [ $size -eq 1 ]
+	then
+		deterministic="$det"
+
+		min_deterministic="$min_det"
+
+		min_pair_deterministic="$min_pair_det"
+
+		min_triple_deterministic="$min_triple_det"
+	else
+		deterministic="$deterministic, $det"
+
+		min_deterministic="$min_deterministic, $min_det"
+
+		min_pair_deterministic="$min_pair_deterministic, $min_pair_det"
+
+		min_triple_deterministic="$min_triple_deterministic, $min_triple_det"
+	fi
+
+	size=$((size+1))
+done
+
+echo $deterministic > $RESULTS_DIR/minentropy_collected_memloop
+echo $min_deterministic >> $RESULTS_DIR/minentropy_collected_memloop
+echo $min_pair_deterministic >> $RESULTS_DIR/minentropy_collected_memloop
+echo $min_triple_deterministic >> $RESULTS_DIR/minentropy_collected_memloop
+Rscript --vanilla processdata_memloop.r $RESULTS_DIR/minentropy_collected_memloop
diff --git a/tests/raw-entropy/validation-runtime/processdata_minentropy.r b/tests/raw-entropy/validation-runtime/processdata_minentropy.r
new file mode 100644
index 00000000000..ca560f3017b
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/processdata_minentropy.r
@@ -0,0 +1,37 @@
+# Calculation of the lower boundary of the min entropy over array p
+# H = -log2(max(p))
+#
+min.entropy <- function(p)
+{
+	p.norm <- table(p)/length(p)
+	-log2(max(p.norm))
+}
+
+args <- commandArgs(trailingOnly = TRUE)
+src <- args[1]
+
+filedata <- scan(file=src, what=numeric())
+
+#
+# Only take the low 8 bits (i.e. modulo 256) to make the
+# min entropy data comparable to the SP800-90B data which
+# also takes only the low 8 bits
+#
+filedata <- filedata %% 256
+
+# Gather all odd and even entries
+odd_filedata <- filedata[c(TRUE,FALSE)]
+even_filedata <- filedata[c(FALSE,TRUE)]
+# Now calculate the pairs by simply "concatenating" odd with the even data. As R cannot really concatenate, we multiply the odd by 1 mil (an arbitrary value to guarantee be larger than the largest value in file data) and add the even entries
+pair_filedata <- odd_filedata * 1000000 + even_filedata
+
+# Gather all triplets
+first_filedata <- filedata[c(TRUE,FALSE,FALSE)]
+second_filedata <- filedata[c(FALSE,TRUE,FALSE)]
+third_filedata <- filedata[c(FALSE,FALSE,TRUE)]
+# Now calculate the pairs by simply "concatenating" the data. As R cannot really concatenate, we multiply the third by 10,000 * 10,000 and the second by 10,000 (an arbitrary value to guarantee be larger than the largest value in file data) and add the first entries
+triplet_filedata <- (third_filedata * 10000 * 10000) + (second_filedata * 10000) + first_filedata
+
+round(min.entropy(filedata), 3)
+round(min.entropy(pair_filedata), 3) / 2
+round(min.entropy(triplet_filedata), 3) / 3
diff --git a/tests/raw-entropy/validation-runtime/processdata_ntg1.sh b/tests/raw-entropy/validation-runtime/processdata_ntg1.sh
new file mode 100755
index 00000000000..9059f6061af
--- /dev/null
+++ b/tests/raw-entropy/validation-runtime/processdata_ntg1.sh
@@ -0,0 +1,23 @@
+#!/bin/sh
+#
+# Process the entropy data
+
+############################################################
+# Configuration values                                     #
+############################################################
+
+ENTROPYDATA_DIR=$1
+RESULTS_DIR=$2
+
+if [ -n "$RESULTS_DIR" ]
+then
+	BUILD_EXTRACT="no"
+fi
+
+NONIID_DATA="jent-raw-noise-0001.data jent-raw-noise_memaccloop-0001.data jent-raw-noise_hashloop-0001.data"
+
+############################################################
+# Code only after this line -- do not change               #
+############################################################
+
+. ./processdata_helper.sh
-- 
2.55.0

