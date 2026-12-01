Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449A6606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y3nXdF/D;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vX1M3N/2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11C7D80E10;
	Tue,  1 Dec 2026 21:33:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B0n8OiBPEWRF; Tue,  1 Dec 2026 21:33:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0FCF580D73
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160802;
	b=qXdGqthtGzojRsHMF/kMqjaySVVNAnm7bVcvL9CNijmTOqI2fVXJ+Zlj80n6/k0JEHI9
	 ExWZEwhvFIn4HGi/WpGA0CdcvV6ulC3kKgv98f6d6bWqpB2wHKiSBRCYFg9wQtoiskuqf
	 JICa2e82ivYhkf4DPOZs1bTWvqnQ1vxYAvIMBBEiHI0DCmm86sNftH1iWIQZvTY2n5bx7
	 idMpsesDko+fx19lxjGpoj6Y3QaTvv8i2wqTV2/n/MXJNPLZmrNrtux876vuhmKb3k/+Q
	 MDSQUvb6XmcLeA70pDG9zu3jEPQ1Vlu3jcSM+vDcZkF8+3DlufDMJwfhej2SwirOe8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160802;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=i6xtG6lxpLF1/B5ScQUCwMR07JqX9KsUgJddL3+vYjw=;
	b=jX1sRxGZn8efNf/ROy4EP2q8PJlz5q9O0kFeeNJMxLnX1+5loxSLCF5rGgs9tHRrtMu7
	 +Uu6kfvUZtaK95TqZnzYEMjEt7o1GKvw8ksbfY2QoXZZ2WqwZA2oeqo/BxYXYfiy/Es05
	 puPVGBhO4zWYLp+8HXFyketESMRI9kqXY9VpnVzuZf658dmqSuwK0zg9V948k7pEIa8yr
	 fcrxd0diuy/8CCw4jIjX1sC/RZu1E6PPSTT/snyTIGhwp+Lc4dAuxaKSQPgXRKPTz974I
	 swkZ00jqJdHijVC9iMOr9kx2B3ILmTozOgSOnKZ8/1mWBol/QCbY9vXoDfgEfbfZafw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160802;
	bh=i6xtG6lxpLF1/B5ScQUCwMR07JqX9KsUgJddL3+vYjw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Y3nXdF/Dty65LPfhgkvXDei1Df6qpO1jWlhoi3KzPevpO5BRYsaf4ysKSr0U7iuqM
	 bSq1RSjmKhKqz3aZHqDPJKbn6i1xZSFZvirEwf1mT0WNII1+DUCgmfhhhshbjbKzCU
	 o1Bb4G8//Eqhl/B9EuU0+JA/CZ81F6FEmLFIB0/1Uusr6FoX5QVyzZpEbDq4bsKeis
	 dfys97oSe4owshMh50PSD4O7xAgyF6gyWdndGmid97SOfd31Zg2tgcBvcPd2cK/c3o
	 41w1SM9l8IxZzCKthzyiDDTypDV/knFSzcgh4M03hFJxoBsqQ/CqXTWK/ezYUTzEc+
	 HLT5H8/fy8MoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0FCF580D73;
	Tue,  1 Dec 2026 21:33:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 89C0BAFC
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 779394061F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AOu6srddrZEJ for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 706F040582
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::329; helo=mail-ot1-x329.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=vX1M3N/2
Received: from mail-ot1-x329.google.com (mail-ot1-x329.google.com
 [IPv6:2607:f8b0:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 706F040582
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:19 +0000 (UTC)
Received: by mail-ot1-x329.google.com with SMTP id
 46e09a7af769-862b98b2e47so4981658a34.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160798; x=1796765598;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=i6xtG6lxpLF1/B5ScQUCwMR07JqX9KsUgJddL3+vYjw=;
 b=vX1M3N/2j29/93JsIgZkNE2URkKFxxEkRtaVy9+R+ycz9KsquhRKQ88opfRUCz5rrY
 bhEZIzHbhEytiBGqDfhmfhVw7iZRKeam85/Dpi3Y8cPwpODmroJ5/WgTe30dNy+6xwNu
 jSYvSMtrd0tTt5PiX6t3tUtdWLSTBYI0He4GVdb3hqHaHF6UxfoiB5kAYoeE01go9eFz
 xBzZGoJtT/01uDJe44d7rlHc5mFIHWzTV0MV6cNzegspABPCN8gbRhyLoR8hUWpY0xxC
 vhYQyzFlFSwgNULkKa7dYU/w4dfwrzCWmloQ7i71yIKG5lSs5+tW1y9T2zGIYpt1O9D3
 iRUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160798; x=1796765598;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=i6xtG6lxpLF1/B5ScQUCwMR07JqX9KsUgJddL3+vYjw=;
 b=UwP/AQC35Ac4zLUSSF0iRZog8nvWZsPFgMbDgtJ7hN0Je0qzIK/K6W5TTetjbOykBh
 7StskKrSqRQA+1Qjy0oo4/kJRMWocceWQHOr75Zw3TojyAeRu9tV0/B91Nibj7Hbp68g
 MoEtkRO6naDAaU9zOFYeB6KS2A2lX5yj0SXSPCANyYJxvcb6J/iddGwGbw0/GUsSECZD
 r0ed1x9Cm60TiPYuHdT1xjn5ikT+HBnuTkrM7+KF+wRJhzN3ht2Vrz9ptvxe0NHUu1+4
 EJgA5/dPTtDJh1/oeYxNQfDL2pF7HP1PBkwMXL9f7a86Mw8YHP5RzGSQVSWV7t8AjPAu
 4LVg==
X-Gm-Message-State: APuU4Z/35hNM3hJhdk2xBz42Y6hx21q3lUczyXNgC+JTLeN6y/kQw6hV
 1ApSYW+FlNCMx6PinKHRJTpN1MvvX49rXf4JhITrB3V5WSrRVosIXA+m
X-Gm-Gg: AZFdTZeYIQlgBJ+7qn7Iozr8Vkdcoih5cxq+ZYrcXxQbL5DmS/1+Nu2A+OBrGtOcsp+
 ShKgZL6PK+n9G3fP8uY1TVtLHZBZI/tkLX+hu2OPc6JjCG/plqla77KLuHOP6nzWEpzHO1uL061
 cmJH4Qdi0ACmxOuT8MRPpXuoUSZR5S/OCAfItFrNQMh3P8QW3rev3kQL7+TJ3V7j+HxbQhCM8eR
 5zzIShoSKkVxFcVOR1kCKpldRLN4CyqNH/mbVhgGBENClKTBfV9tKBCm06QHxyD7XFMf0BZA4T0
 6UdWB8YEa47kFgApL1sNXdn+6Ph2df9EQrJBTMbY6or7M60H+9SOjGqflkeZrqS9x2kF6pCll+m
 rfv6h+FwlzOKUKqk1S/0otpJjLEwVifTKdqdwYGPTplXCr8nQohIjYKD7axPjb/GueGuvmpsxkN
 +KMYDEiP/kr++0WntL+0fios43l2f4sgL27OE7odbDWulosgma+Wlbfh26PzqKIrVXn0CDw2PhI
 oTGcnwWkI70xFx2AqjAPt2ROncYbzLWY77hrDjsHuw8//EQSiRhSz2h3ynn7IOT+/JYsKaCelsw
 d3aMoA4lpBJRKVArBYhYIj7TR1JstPKHNoJlRaEq1+ZrdK84rlHr49FOj0exYPgNZ0m3pAjy3YB
 rvODBtT+fXiZKW0fQhCpJ66WzZVUTgJTJNWlefay73p3+kSa+ydxIJx7z3XkYmi7h6YqdsIRjeC
 qh3jhtClpEGirsKUd97M4BqgCL3kb+0OJPbYfM5Uso3kebrCjSG5UuTA==
X-Received: by 2002:a05:6830:7181:b0:804:d4b0:a36 with SMTP id
 46e09a7af769-86315922242mr41580439a34.27.1796160798111; 
 Tue, 01 Dec 2026 13:33:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v3 00/11] net: lwip: serve Fastboot over UDP and TCP
Date: Tue, 01 Dec 2026 14:32:41 -0700
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBREr2K6toZfFIor72FctKWFb4CStlYN4
 e4W3LAxJrN5ycybiXjtUHty3k3E6Yge7ZAg3++IasXQaIp1YsIyVgCwnPqH7DHQ7okjNcIHaW2
 gESiUNRSylLKCiqT16LTB12q+3r6cpnetwqJbGi36YN17vY6w9P6/pGQ0PyrQxnAJJrs0vcDuo
 GxPlpfIth7+28OShymhSn7iMudm65nn+QNKEEbjGAEAAA==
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
Changes in v3:
- Rebase onto u-boot-net/for-next with the core download-reset and SPL
  Fastboot changes.
- Use the core reset API in UDP and TCP abort paths. Keep the U-Boot
  proper boot/flash guards and update tests for replacement downloads.
- Link to v2: https://patch.msgid.link/20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com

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
      fastboot: refuse boot and flash without a complete image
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
 drivers/fastboot/fb_command.c         |  57 +++--
 include/fastboot.h                    |  21 ++
 include/net/fastboot_tcp.h            |  12 +-
 include/net/fastboot_udp.h            |  49 ++++-
 lib/lwip/lwip/src/core/ipv4/etharp.c  |   4 +
 lib/lwip/lwip/src/core/ipv6/nd6.c     |   4 +
 lib/lwip/lwip/src/core/udp.c          |   3 +
 lib/lwip/lwip/src/include/lwip/pbuf.h |   2 +
 net/Makefile                          |   1 +
 net/fastboot-udp-common.c             | 330 +++++++++++++++++++++++++++++
 net/fastboot_tcp.c                    |   2 -
 net/fastboot_udp.c                    | 303 +++-----------------------
 net/lwip/Makefile                     |   2 +
 net/lwip/fastboot-lwip.h              |  21 ++
 net/lwip/fastboot_tcp.c               | 371 ++++++++++++++++++++++++++++++++
 net/lwip/fastboot_udp.c               | 120 +++++++++++
 net/net.c                             |   3 +
 test/dm/Makefile                      |   4 +
 test/dm/fastboot.c                    |  68 ++++++
 test/dm/fastboot_tcp.c                | 180 ++++++++++++++++
 test/dm/fastboot_udp.c                | 388 ++++++++++++++++++++++++++++++++++
 test/dm/lwip_ipv6.c                   | 128 +++++++++++
 25 files changed, 1795 insertions(+), 308 deletions(-)
---
base-commit: 8aae0c6383a79533b790c25b7a8b0901da6ebd4e
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
change-id: 20261123-submit-lwip-fastboot-v1-17d16b7bb919

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

