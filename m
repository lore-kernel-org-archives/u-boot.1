Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEAC606A324
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eFUBb9n3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6Y088jO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC45680D45;
	Sun, 29 Nov 2026 06:54:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EsCIkb9t1GkP; Sun, 29 Nov 2026 06:54:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D711780C81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935286;
	b=KtpV262WfKSd+YXMaqC/dJvt79dBz+6eAF8JUb4G3BQZREYH0S2JtFLdYX/z5ZdBjM/R
	 veTBHoNEO2uvS9tTYjnfGbmxZH4q02MoT7KJkVZx9r9nbiztlIC9YaRNSH9PVraRBurQV
	 U8FbOckDEedTZyDkT4fAAVxk4bDxTwAfr0uSc9fPtXhLUF/x+HIazCiuDK9Tv2nfuxGvr
	 /k/+7g5kbi5MDeI8mFR0KBPvHYeu9uuBDfDqkrx+zYBgweZ3JoVnPqd5IOgwWvFpgRL3h
	 eVzlHbJI7AI+hRyMIfnDJ+lC2tz+29FMcD2cMw05mf8q8SdRcT7aAUEZlzU/8ftYEpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935286;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=i507uutxuNsrxk6rqFGTSfl8ikKe9cFg3/wVpsPMNN0=;
	b=lGxQWALZfdQ1XIuVcXpa0qsSK8OErendx6JM2+qxPr6biMJr6e2RqLxcH2xsG9t8Nh3Z
	 PjkAVR+u5n7yxmoQfVrCYH/02bHsM/IDUET/XDPqQXvyuUWhWjOUTzKdCg86MIhW8lW0s
	 HvSjiv98lnspePgzO6l1uN6613FBLbzxyCDbYH0zmUYoukSHYOlJurxIGcUo3iZ2kLRar
	 MRB7Pvzs2furJT3OaoFMPPo6vibLFG1WQ74LpzkhOonMPWJorgoqR9F6FMP1CtfYgFmTj
	 NGvpQezttz3ljSn5vBg7vTTvFRvq+f/ui/hgF6JfyEUJPhbgg5w/0LPbyVDVsRi+Z7A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e6Y088jO;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935286;
	bh=i507uutxuNsrxk6rqFGTSfl8ikKe9cFg3/wVpsPMNN0=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=eFUBb9n3EBFFbuYrf3RPL39Pj7M9FATijKc/1oXTcbNs68uIDG6AwV5HpnISflCg0
	 b8AtKSIUA3aeBpEjpFUq2XekvEzVSxYvgp58rOrdtE9fVMlJtE8z3tmr0mz5UMPLFB
	 88fKCxe6qZSULgKJ5VKe+WQTOGVD2uE85tRujaPcJkVGBJ5XV6weawDehkLjeuV+oW
	 /WiwzPGggvHW4qzNRTyPua9At5k77kHOUwTfUc+hnIgHUy8zZrRWcG1xH4teyqf0PH
	 Qxvq3zflUyV+VrJI3F51k7Omnd9G+in56fVQN1h5GrGU5onNksygEab3CA7KJ0mXUX
	 FNrl1aSviTGKA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D711780C81;
	Sun, 29 Nov 2026 06:54:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A654149D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9823380C81
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zFlOfnmoYJ9k for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A25A680C7B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=e6Y088jO
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A25A680C7B
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:42 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-862bb0a189aso4083166a34.1
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935281; x=1796540081;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=i507uutxuNsrxk6rqFGTSfl8ikKe9cFg3/wVpsPMNN0=;
 b=e6Y088jOz6uG0zutTaodTzPcGTpdIdncC2+2o1hQb1BKJl+CJeJhg1s7fQ3Vn4wuTo
 PSF78dwkezWXR/8xD8JuupTZ+xP0oej96yJcxWBRWut6U5e00DOsX6Fgmoot70yfmmCw
 n5rFJ2wGAedsK2mKtPzio5oczMxuNuHS2JHn2W7MYb8qH+ohei3MpXuOfOPwOv895WoG
 aQI7XbNxol8v/RfjpMweDPkTfa0e7/n1/NxHRfc7gT0VJldldXaKEteuxSAoVwBxit+S
 nClSKifUg3aY+YomsphcGiTi7nLZcretEB//M/1dUZBd2y0GpXuVG2AqRCyf0oxyyVQc
 jUfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935281; x=1796540081;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=i507uutxuNsrxk6rqFGTSfl8ikKe9cFg3/wVpsPMNN0=;
 b=epB8evxkfJYOP4YGZIBxGhY0UrpPBykgeH8wwO1y+2KMMyOOVMOmKMMy3U4a2okxZB
 uihKCdcQhFIf2+ZoBWZSDO3hj5QbTz1Fu9ClJpTTcTk9ypnpTEp9KxsCFbFk1uNZrr04
 gIXAqVSA4+87A101rDkYBgSDjvK/8ArfYKid55E4fPSUvDpmou/29fqdtr6Ave0Xc0Sn
 krkd3LAOT/ogwnwZDwid5C0rB/Cc8x+9j/GX60SXI9+ji+Xuwg8AP2REEa6has39mVc3
 S82kH7BO3unfDooh/BH940yy4YEQSl2I+7FyUsF2caig1hMIYWK4Od4Jon18+VfPy7jC
 U3rA==
X-Gm-Message-State: APuU4Z8fbwQNc25Jo6LfUTeEpuV7EEYOiNxKSnf8WSqP12YBAuB+vzh0
 b29Vlx4A4yCeyK17lKXTwSDP0DlLbfCRuY2DUnv7/OO5vBJxJdOyvvmT
X-Gm-Gg: AZFdTZfdp+5rU4ZdEdrd43k9aQtbDeNWkSsUYawP0ueZ0nvycwElJJEj45ivAPE25RY
 dMw8VM4AHywutjHMEHItNQGpffdnJN6h3NIyJgV2WEfdDnbdWOrd44ouZTO6+/c4hVJteCkcRPa
 t/brg8BEowO2cNQGP9uKTQYbYTuZMXQKvbyEixMs0S7RxGs8o0QidQ8rJHM4O22tKVDZXfTp6bA
 TLTHN1eVmDT6IKUxo13GibOrFfjvMjvS+QDy7L374KF+ewutJANpofjGPrLIyuBkrew+NxCijD6
 E8e6o01qAwg4F8GateXk32Kxs2aGvkUvmIIMp3arbg6bqZQKHejske9/R0IzBStX7Z+Ksyoou1i
 fdDr3XZrt18szOx+rSzguxGZI0imp7dx+5Gs81DdXyoApEKEMFg+QJE4gKMPjy0fpTLnNYl3DMi
 4yxihzr+NjNBdIyUi7cCQ47LQd1l9hJN1QtsKJmQMH0AIk054UlFLmpi6A1LpNSrcc6i2Pzbxwx
 spSCk6uI3HMAxO4PaqIkaF0BFI4a/BADYRpeu7/V0Bu2AK55jrE1inxDQpbM2ueW0t6CYNagy+G
 9icxsfIwh5MwUiHqaE5zMkXvNQs3EjkAMH4oOixUBcY3MBKU8nNFZK+0LRiIIZpvYdadCyUFprX
 2s6nMlXB/wMFIsmyBGjNNaDk3V9SU/eZFVXm1tt00+x8NtonnQ/CxVa5fwX2zlazTMbr5OmBDYc
 8mr4toayHFZRP0ZgxmuinTJKzEeUFw91AZ5vmXJuryoLUWC9677S5qpBMJSgcEGYzZXQdcI/HlJ
 cR/
X-Received: by 2002:a05:6808:c1cc:b0:4f5:7723:4c9c with SMTP id
 5614622812f47-57a0ab26d6dmr27542527b6e.30.1795935281133; 
 Sat, 28 Nov 2026 22:54:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 00/11] net: lwip: serve Fastboot over UDP and TCP
Date: Sat, 28 Nov 2026 23:54:31 -0700
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0K6dgxTDIgr7mFY0DKFMUBJW1FDu
 LsFD2DyNy/57/9VeHJMXtySVTha2LOdIshTInTfTB0Bt5GFTGWOKDPwTzVygOHFM5jGB2VtgAU
 BixZzVShVYimiPTsy/D6W7/WPo/ogHfa5vdGzD9Z9jusF997/l5gUsotGMuaq0KRVNzY8nLUdR
 b1t2xcRhkPR0AAAAA==
X-Change-ID: 20261123-submit-lwip-fastboot-v1-17d16b7bb919
To: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 Simon Glass <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
lwIP. The UDP server shares the legacy protocol handler so both stacks
negotiate a session and give the host one response per sequenced request.
The TCP server handles length-prefixed frames across segment boundaries.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Extract the UDP handler without changing legacy behavior, then fix Query
  retries, Init negotiation and sequenced reads in separate patches.
- Invalidate an interrupted download so a new session cannot boot or
  flash a partial image. Preserve board boot commands that do not need
  a download.
- Keep the UDP sequence available for an Init retried after a running
  command. Preserve Error replies to unknown packet IDs.
- Wire each transport into the fastboot command in the patch that adds
  it, document the transport interfaces and share the TCP port definition.
- Start IPv6 when each lwIP listener opens, without delaying IPv4.
- Add sandbox tests for UDP retransmission, TCP framing and listener
  startup.
- Link to v1: https://patch.msgid.link/20261123-submit-lwip-fastboot-v1-v1-0-34c1eff8b1f0@gmail.com

---
James Hilliard (11):
      net: fastboot: separate the UDP protocol from the network stack
      net: fastboot: pass complete UDP packets to transport
      net: fastboot: preserve UDP reply cache across Query
      fastboot: reject boot and flash after an interrupted download
      net: fastboot: negotiate the UDP packet size on Init
      net: fastboot: reply once per sequenced UDP request
      test: dm: exercise Fastboot UDP sequencing and retries
      net: lwip: let UDP senders avoid neighbor queues
      net: lwip: add UDP Fastboot server
      net: lwip: add TCP Fastboot server
      test: dm: exercise Fastboot TCP framing and lwIP listener startup

 MAINTAINERS                           |   6 +
 cmd/fastboot.c                        |  16 +-
 drivers/fastboot/Kconfig              |   8 +-
 drivers/fastboot/fb_command.c         |  72 ++++---
 drivers/fastboot/fb_common.c          |   1 +
 include/fastboot.h                    |  26 +++
 include/net/fastboot_tcp.h            |  12 +-
 include/net/fastboot_udp.h            |  49 ++++-
 lib/lwip/lwip/src/core/ipv4/etharp.c  |   4 +
 lib/lwip/lwip/src/core/ipv6/nd6.c     |   4 +
 lib/lwip/lwip/src/core/udp.c          |   3 +
 lib/lwip/lwip/src/include/lwip/pbuf.h |   2 +
 net/Makefile                          |   1 +
 net/fastboot-udp-common.c             | 329 ++++++++++++++++++++++++++++
 net/fastboot_tcp.c                    |   2 -
 net/fastboot_udp.c                    | 303 +++-----------------------
 net/lwip/Makefile                     |   2 +
 net/lwip/fastboot-lwip.h              |  21 ++
 net/lwip/fastboot_tcp.c               | 370 ++++++++++++++++++++++++++++++++
 net/lwip/fastboot_udp.c               | 120 +++++++++++
 net/net.c                             |   3 +
 test/dm/Makefile                      |   4 +
 test/dm/fastboot.c                    |  68 ++++++
 test/dm/fastboot_tcp.c                | 180 ++++++++++++++++
 test/dm/fastboot_udp.c                | 388 ++++++++++++++++++++++++++++++++++
 test/dm/lwip_ipv6.c                   | 128 +++++++++++
 26 files changed, 1812 insertions(+), 310 deletions(-)
---
base-commit: d778970a189b977c14f93961d7009f404d895b5b
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
change-id: 20261123-submit-lwip-fastboot-v1-17d16b7bb919

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

