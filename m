Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F89606A338
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vYNgJMyc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XveaQmPW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 577E7406D6;
	Mon,  7 Dec 2026 18:14:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mCywt5uUJEVC; Mon,  7 Dec 2026 18:14:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76F2C406F0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667280;
	b=CrUsRPHwIW2+l1OKoKkeTygayTGiRJGw5sYxorH21D7Vd1oQz7bUiH4YNu3qjx+eqkiQ
	 IYexZwU1YZcGZ/vPbBhWsHoUoCgOOahixNMp6W3BxWnOApTKPCVlM4z28BrFPHK4zazs4
	 ZHJX00dnPxrai+X1JwVai0AwVwWc1QMgKLGNLbr1jTqhyzIasyjIAMxYSCQ99armG5ekk
	 EkmQIrJGY4EE6y3cHlNns5q00SnO36mo63j1BH/4UpUlVVSeZFcuJpVZom9DGl9BpLLBh
	 flz9BK+JZA3DgHQvCPPJ86Luqu58f26DNkZfgvmoji8ZNiGPYPRjrSrkcJSJXJ4LbmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667280;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=cdb9so3ZVcoD5RK2NSGagllPHBVorlUzY/vByP52aGU=;
	b=n5epyCyYj/hzWYlBO1TaJ3j0btiYubcsNtvFDjQ7PdSjFWcTMxPxJNYLzRgoMN3tmi8i
	 HL1vzvS9tilx0XwY7Y6vX/4mBLgoSnSM6dUNWzbj85X0t7KUVPIwAmVhu/5Ra2TEDzwb/
	 nBbKo56swMdMy5rRp4jIZ02yCovK8Z10UxORF38J4WTYUV20gGIIYEtDdKGIwdUOXmTXc
	 tYfm3aoA1Uuq73ecFtdkvrATLMrUBufDsqoyKD+z8B53SSBEr0VYGPaQYHjyGtnzE0LyL
	 oaTulEfXLZGhIC+ICi9MyOGbkNk1Fz6SgEfdpq7a6VB12JpyD4aGtGGs0n5ImvqPG0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667280;
	bh=cdb9so3ZVcoD5RK2NSGagllPHBVorlUzY/vByP52aGU=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vYNgJMycyq3UEBD3FUkgtV3zLuMrbpDLlJNCOCxwzPvSgfMJoTt+uADzML69q+7NH
	 NxbFmTCfdmXM1S7fGUfMHuA7s6aqCVkxqFlC8geb+f2UL5Tund+OJp9dKtyuAHtetJ
	 Ex9gtib+72B0Va4p6+QManKfbOD3DOn1vMuMD55aLENRcH3pTTLCl/NjX7HtkF3Ltl
	 zrowyYqsChmt1+yN/SFJOQAiAxBNYyGM/wG9lqU1MI9/j/mVbbR22Nn0uPbzN6+PsU
	 sHjzGr/5sLjF/qHs3FlWHhZO7mC6Asw5wdc7BugiunJqFn5GSFXjNitwYfHk2znlM5
	 P4NQBDvRRCeKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76F2C406F0;
	Mon,  7 Dec 2026 18:14:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DCEC125C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CE9E680D9F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 41WXHxW3BDbl for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BDF5280D99
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=XveaQmPW
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BDF5280D99
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:38 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-862a5b64755so1946740a34.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667277; x=1797272077;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cdb9so3ZVcoD5RK2NSGagllPHBVorlUzY/vByP52aGU=;
 b=XveaQmPWzecYtnL4BzXajTBSg6OKQhuqylbfRy4sSJTpyAa32zbGXUppRvLdZSSBa7
 18tYee/2kjkbOM4mviSKigOOv1kFBO6PE5cHYrWxt/fm2xhlpiTc/wB+QRIy8DCkyURx
 ++3VIB0OUnu3ihkEkJ/wtA/kqJMDwSTH4LvMNMcJvg7df+ooZFXtcO+b3AxuZa0vRE/H
 i+q/Cau4cjBviuYw9NLk9e6IIpmF1OPuvCb2ukec8xAzyJ1oqBBvcDvZ/hZyvDBzQi27
 iurHCf6bBGLvuj1RQRQFL5kZqWxwldGRnNcoqvOPy+mShkE8jDq8xNo9esecOLD+4I+x
 l98Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667277; x=1797272077;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=cdb9so3ZVcoD5RK2NSGagllPHBVorlUzY/vByP52aGU=;
 b=B+Be/LPON1ZkFcpvdjhRQodXkdfgEm/UOOj9ntaLfMBGw8IgZ08N7WgAszQYL5oHXb
 V5Yk1UCM4/HBFnIPDKZBVOHDRvFOeN32nICLclTNKeHARTKeJWQBq5k91X3U0GHugd0X
 LQw+RgQ6Wku77wgn65160HruDhsBrwHb22gTrxN0yoLF6HPeQU41c9WScNXOzJBk8ZqG
 IU82ardRAVONeKsJomTg3LkAo2YP+KHtNAn92WywmBBbjlpMc6St9LRedw9zY2RxZbfP
 qVj9cVms30zlRTQkZeTiADiRXAI61pCHN0n5YLccRY8gBIRMxNEv3bEAVFxn5XEhu9GG
 Y6Pw==
X-Gm-Message-State: APuU4Z+nhH+fmhi/ioK3YnUVhqluZremzMi/si/DYAHDW8NApsY6/Mkx
 rayQR/0a+wigwJ8m7xCwnUEUm0P124tmZOFgQiC3AcTjOHvjr6n3bndZ
X-Gm-Gg: AZFdTZeUOnhWXJwQdcwyjJ6TMl6s6rMxn/x+ij7Xk0plGcHPu9aJi1V28fm7JsjIQDZ
 g6HD8DZ3vgnIYtm+avAlXNQoSWbGWa+vzf8qpYvRDmynVUjhSSdKDi9uEXV0Kl0b/YdNWmyiCFz
 yxg5eYMfgFZgmkp7qebmHkjV9VTYKApZxTuByovYxejj5PqvMOpEFEE9yJor4wWHq3bCNwt8fir
 QtRooM487OFKuZmU6yhLxiv0Lv1vHHWtEuUytHqq7VH9eYsKieGwKWHbmG0PKhxgADRq5LUmXyD
 A0u7G4F4r8SGpsfLSHvm/1i49BqvO9zu3LlagX7FEOQF254EhQa82kVCmmZb0oxx2O6gpMvdKRZ
 H3+XajfPMMakedRvgKJ9gqnUGoLbJBfaML7yAJN1KI5ZMRo5HDh6TTAw1dUGGW1UQRMhFHPjrvZ
 nizGUjDknoBW0Yge2D+jJtU5gqSFFS4uH/71dsJU1fVkgnLLtbDKFNSqw/wETT8A8x+elqT4qXK
 6Gemql6bjVxeYpo+gviVaa2bTr4FgCk6Mfnnh66teUnr8luSuxbnru0zSbCF2b5GvYXkpQWUTTE
 tFPaRleCXrHJXs9xAnJpe9f6WFy0ZDGvrvx4F6xz+zkyZti6Wg9ZzMKQuMPvxnR6t2JLh4IQnzD
 zb807qNHyqA0aSt/iTH4eS4L/00ueewyGHSZPCTsHiJ8CoeWeh6GdyB/Lp3o5M5E67qCoD6QwRV
 YZ6CB0i7rrS/9VR8uKczcGqXXmZnwxyZ4ihjUCVPIVklpIbTvxX5wYCT4=
X-Received: by 2002:a05:6830:270b:b0:7fa:ac4f:79a with SMTP id
 46e09a7af769-863f8a310f8mr9851761a34.22.1796667277358; 
 Mon, 07 Dec 2026 10:14:37 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
Date: Mon, 07 Dec 2026 11:14:06 -0700
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNQQ6CMBAF0KuYrq1hpgjVlfcwLmhpZYxQQitqC
 He34EJjQkxm85P57w/Mm46MZ/vVwDrTkyfXxJCuV0xXRXM2nMqYGSaYAaDg/qZqCvx6p5bbwgf
 lXOA9cMhLyFSu1A52LLbbzlh6zPLx9M6xejE6TNz0UZEPrnvO0z1Mf/9X4iVcpBqMtVKBTQ7nu
 qDrRruaTSs9fjty2cHooC50LrdSCWl/HfFxMIFlR0RH6dKgtFmJFr+dcRxftZYLWmABAAA=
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
lwIP. The UDP server shares the legacy protocol handler so both stacks
negotiate a session and give the host one response per sequenced request.
The TCP server handles length-prefixed frames across segment boundaries.

Tested-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v4:
- Use the same completed-download check for SPL boot, U-Boot proper
  boot and flash, preserving the SPL failure response.
- Drop the generic UDP framework dependency for legacy Fastboot;
  retain the lwIP UDP dependency.
- Link to v3: https://patch.msgid.link/20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com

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
 drivers/fastboot/Kconfig              |   7 +-
 drivers/fastboot/fb_command.c         |  61 +++---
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
 25 files changed, 1795 insertions(+), 311 deletions(-)
---
base-commit: 8aae0c6383a79533b790c25b7a8b0901da6ebd4e
base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.git for-next
change-id: 20261123-submit-lwip-fastboot-v1-17d16b7bb919

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

