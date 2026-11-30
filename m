Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF48F606A32C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E//iLR5V;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CuBcHCEq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A627960789;
	Mon, 30 Nov 2026 17:52:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WmVx7O0TGtn3; Mon, 30 Nov 2026 17:52:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6F9960766
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796061178;
	b=RJZzcC2s7CKWWwHUuFz6YsW10vehvlrASNCkpBDUFJPw50LMEnOmjDZsPYUYxIxQKW6k
	 I7OH0WSV8jKDWNaNoi8SNIY9xTQR1lRwesXQywsmpwS15Qo+AUvTRdl529rqnvuXGSJ/o
	 7Y5LVzGVC50uikkqU4rgPyPV8lAJHZP07yK2EmVXIMVI1YpwE0UGurk7HgPeayGrwiAJd
	 GfDcIbrffWsMcmx9sMc9U6i0pOjF2Y2tp8IrOZh8B0E/H56be9Fu4upTWMHGifCfDjYAc
	 3MW40fyCBdg1moaDz1ZcaRDEbbXlMj4cVrEEzTOV7n8QVw005hItBAC+/Hc+seKOzrg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796061178;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ErIWs1Em76XJqWGrq4k5oBgVFf067dQVhkku4rUtpV4=;
	b=SIZsjwUhEcTPufQ3ib7tkAQNAlvloH8Tp7Icp/ut5pvmUCaJ2xC1HsdiuC74Zapz3UzY
	 04CJQWVnDkNSB/QeLGojNunLRo5FR50bP4r+B918wVbIMpd+dywUSCuncKsnjv7CQo5ax
	 UQTpZgGZFYDiWoss1kuhcU/PEFG7p/c4i9cyT9t9HMc5ClwNr0AiXfVMrl1yu8y5v/Z87
	 bPoa0Cp6XgxbXW51X+o/inWChqk1w/RmqxYonaa8YilpKFZaY6OEaYO+LkTpSnSymUcZ6
	 GDnifVKcfDKH8EDCFSreanwEWn1uJt4UpQkl4HJdZvKnT+8zffj01Ez7ppCiAx8M0rw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CuBcHCEq;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796061178;
	bh=ErIWs1Em76XJqWGrq4k5oBgVFf067dQVhkku4rUtpV4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E//iLR5Vo1SBz2inBRI6H5g6VPC6Ufb8kBsYuS9DHmgi9BQCjjrbV0fnF1zBTOzt6
	 jpz3avLU+PYNIAP+y8BqmVfIIcnU1840kVHHIbTlvmlUCEzIU7S9+ZxQ9Zo+RmiY2d
	 eR08LReT95dl8opj+1RTMLfwO4uOLKfVJgkkYvdTIPuuW1JUnArvwx5S4bSeCQakPp
	 VL3mdQPfXiaseNlCVHpEPugNOubuswzwQUwS7h/FwHqdoPiyTM74TnPcxTHOVTreJs
	 or3DOBtXV9lWLWAd4F/GgW/9AHI5Y4cG82g/gClSk2srtzt75qoDr/gcVY45aqf2y5
	 qtcwyE61tm+EA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6F9960766;
	Mon, 30 Nov 2026 17:52:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 045EAA11
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:52:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E9D0560766
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:52:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bCHg63daTRiB for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B5CC60754
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2b; helo=mail-vk1-xa2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=CuBcHCEq
Received: from mail-vk1-xa2b.google.com (mail-vk1-xa2b.google.com
 [IPv6:2607:f8b0:4864:20::a2b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9B5CC60754
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:52:55 +0000 (UTC)
Received: by mail-vk1-xa2b.google.com with SMTP id
 71dfb90a1353d-5ee3e658c70so3507011e0c.0
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796061174; x=1796665974;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ErIWs1Em76XJqWGrq4k5oBgVFf067dQVhkku4rUtpV4=;
 b=CuBcHCEqZTylEAAXXPV7WZmh9e178naJ/EX0Y1BHgJfjNawW0P22mZoPbxnhTtvVSo
 VeM/AhlBYk2Av+4pV+Iy3ueJyz+UzJhrbnRQe3umqgSO7t907oGwXTclMnZvN51MCBZW
 w6gGRE/7noW8Y1+jLBVbD3HNMGOGEfmlgIIWtUL0JVaHZ4gSVZMLJJbarnV3jErC4dJf
 LY7bbPKZysCYoh3IFg6OLP4fVPBHrE1aCHI9eyoyFLp7AN5x7rnyOs6nJkOJWyvOSunm
 5+4LrCVihdoYQiyZvFQbFWK8aQQn0OPYAVm1VRRhZ3c9SUcxU7VXtMFbdHEeELOeI47o
 646A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796061174; x=1796665974;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ErIWs1Em76XJqWGrq4k5oBgVFf067dQVhkku4rUtpV4=;
 b=CPqcff4zcKeCCVH43Y2VqRmbQLNffBKY4lShi5uK0pIDYutjEeRguXI3d8O5fTwpbk
 Df6xXhkTPPI3DbEviB/3VPgONvycoJuFXGn3Ub2R0SWuS/GH9tpsAZk4CoXVPEzNpC+N
 TGm9cZeGIIvNc1bx82+FeY9I9icIzZ3qGTG2BLHkboYMnzBsC+E+mGXAcMz8tdVyk2RS
 0oA80KFkDsdqjOQSLRiOszHgrqcluVuJoTQ35JfyXz/Mp+7AhIuWmstMtraDH6q5+o9J
 /e5xTV91rKjZpY80P1gpvdYjovnYR8k6d79P1tWy6EjDz8OpS3WD+0reJoj8d2NnzkNQ
 2Zeg==
X-Forwarded-Encrypted: i=1;
 AL+hErFivkiyIm6eHjPXekUFBYPdgxb6/GpSnSQilfPEkazb2d67QeqO2yZiJtqW4YiKxmgW1Q+MqlY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9sUwZMH9ty0BkOJs1G0vDxLliHS0JP3C6737FsVRIrDk8txKi2
 Ud+T0fS+4t1Tli77Z6SMqmgzysSu/O/1UVUCmhcPtQBpli4GdG6MPjKXcmCoADuB/BQCFTw94Ws
 Mx8B/smZmQGG5vnEqza5lN26HXIoJ1pk=
X-Gm-Gg: AZFdTZcMPQEjR/WAyLJ6QgoknV7wQbW2B4tQSnajPtNU3MCcVrEyMOL4z8elgoeaKKf
 Kog6o+ucLSiKMl4IlfYfj2gQWxXRbw5CAE6si0F6hjvJqFIjmi47DLkUBeKwym2GM3ezKYlYm8J
 4AujWa57OQnFh5dX3kV9AAitqqVQirglQepYCRPRypwQOnZOxaZhWvZmRXcjyabnpdZqs1cmTx1
 t2QAKJChI6kjJ9FD0RQz0iVYqrisFqvdRNwebFDIIy1x+nipcjmwRpK3x2RVuUaHjfXp9w2wSIK
 QTdKSjqHCm+aZjHERIMgC3NCXfYb1+Da5LugUx0xe1F14Chgiegka68503z6DDYJLw7mBoTU8MV
 01Ag/C8o2i1nRWnzNOJtfS8AZS+Sr1ohQptcrYypV1z7hCbBrE4J14gy1+qFQc+y0UtbM4PuaYJ
 m0Xe9CawmN4uX7/FNwZWoqt/1EFYfPk99P565B1i+PGKqAEtbbhNf3JKeTitETbIpjbKYpMVayq
 iFIwwi6dohcW1WfPbtzO9KiBq1KLWc=
X-Received: by 2002:a05:6122:488e:b0:5ea:c120:4514 with SMTP id
 71dfb90a1353d-5ee8af3457cmr22459390e0c.15.1796061173861; Mon, 30 Nov 2026
 09:52:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
 <20261130063009.110517-1-peng.fan@oss.nxp.com>
In-Reply-To: <20261130063009.110517-1-peng.fan@oss.nxp.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 30 Nov 2026 10:52:42 -0700
X-Gm-Features: Aa3M54oZEW5xZMRu7EfFyf6nmm5oMWl1Up12ZcPjQ0ETkcvdsB70mjQchuG4RtA
Message-ID: <CADvTj4qwcCq1WENEy28BLdDQmADPCL3KG9Q=1o93YcenebnHZg@mail.gmail.com>
Subject: Re: [PATCH v2 00/11] net: lwip: serve Fastboot over UDP and TCP
To: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, Carlo Caione <ccaione@baylibre.com>,
 Petr Hodina <petr.hodina@protonmail.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>,
 Casey Connolly <casey.connolly@linaro.org>, 
 Sam Day <me@samcday.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
 Alessandro Rubini <rubini@gnudd.com>, Julien Masson <jmasson@baylibre.com>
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

On Sun, Nov 29, 2026 at 11:33=E2=80=AFPM Peng Fan (OSS) <peng.fan@oss.nxp.c=
om> wrote:
>
> On Sat, 28 Nov 2026 23:54:31 -0700 James Hilliard <james.hilliard1@gmail.=
com> wrote:
>
> > Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
> > lwIP. The UDP server shares the legacy protocol handler so both stacks
> > negotiate a session and give the host one response per sequenced reques=
t.
> > The TCP server handles length-prefixed frames across segment boundaries=
.
>
> Nice!
>
> How could we test this? Do we need some changes in Host side?

No host-side changes are needed with a current Android platform-tools
fastboot client.

Build U-Boot with CONFIG_NET_LWIP, CONFIG_CMD_FASTBOOT, and the
corresponding CONFIG_UDP_FUNCTION_FASTBOOT or
CONFIG_TCP_FUNCTION_FASTBOOT option. Set ipaddr and netmask to values
reachable from the host. For UDP, run:

=3D> fastboot udp
$ fastboot -s udp:<board-ip> getvar version-bootloader

Stop the server with Ctrl-C, then test TCP:

=3D> fastboot tcp
$ fastboot -s tcp:<board-ip> getvar version-bootloader

Both use port 5554 by default. The series also adds sandbox tests for
UDP sequencing and retries, TCP framing, and lwIP listener startup.

>
> Thanks
> Peng
>
> >
> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> > ---
> > Changes in v2:
> > - Extract the UDP handler without changing legacy behavior, then fix Qu=
ery
> >   retries, Init negotiation and sequenced reads in separate patches.
> > - Invalidate an interrupted download so a new session cannot boot or
> >   flash a partial image. Preserve board boot commands that do not need
> >   a download.
> > - Keep the UDP sequence available for an Init retried after a running
> >   command. Preserve Error replies to unknown packet IDs.
> > - Wire each transport into the fastboot command in the patch that adds
> >   it, document the transport interfaces and share the TCP port definiti=
on.
> > - Start IPv6 when each lwIP listener opens, without delaying IPv4.
> > - Add sandbox tests for UDP retransmission, TCP framing and listener
> >   startup.
> > - Link to v1: https://patch.msgid.link/20261123-submit-lwip-fastboot-v1=
-v1-0-34c1eff8b1f0@gmail.com
> >
> > ---
> > James Hilliard (11):
> >       net: fastboot: separate the UDP protocol from the network stack
> >       net: fastboot: pass complete UDP packets to transport
> >       net: fastboot: preserve UDP reply cache across Query
> >       fastboot: reject boot and flash after an interrupted download
> >       net: fastboot: negotiate the UDP packet size on Init
> >       net: fastboot: reply once per sequenced UDP request
> >       test: dm: exercise Fastboot UDP sequencing and retries
> >       net: lwip: let UDP senders avoid neighbor queues
> >       net: lwip: add UDP Fastboot server
> >       net: lwip: add TCP Fastboot server
> >       test: dm: exercise Fastboot TCP framing and lwIP listener startup
> >
> >  MAINTAINERS                           |   6 +
> >  cmd/fastboot.c                        |  16 +-
> >  drivers/fastboot/Kconfig              |   8 +-
> >  drivers/fastboot/fb_command.c         |  72 ++++---
> >  drivers/fastboot/fb_common.c          |   1 +
> >  include/fastboot.h                    |  26 +++
> >  include/net/fastboot_tcp.h            |  12 +-
> >  include/net/fastboot_udp.h            |  49 ++++-
> >  lib/lwip/lwip/src/core/ipv4/etharp.c  |   4 +
> >  lib/lwip/lwip/src/core/ipv6/nd6.c     |   4 +
> >  lib/lwip/lwip/src/core/udp.c          |   3 +
> >  lib/lwip/lwip/src/include/lwip/pbuf.h |   2 +
> >  net/Makefile                          |   1 +
> >  net/fastboot-udp-common.c             | 329 ++++++++++++++++++++++++++=
++
> >  net/fastboot_tcp.c                    |   2 -
> >  net/fastboot_udp.c                    | 303 +++-----------------------
> >  net/lwip/Makefile                     |   2 +
> >  net/lwip/fastboot-lwip.h              |  21 ++
> >  net/lwip/fastboot_tcp.c               | 370 ++++++++++++++++++++++++++=
++++++
> >  net/lwip/fastboot_udp.c               | 120 +++++++++++
> >  net/net.c                             |   3 +
> >  test/dm/Makefile                      |   4 +
> >  test/dm/fastboot.c                    |  68 ++++++
> >  test/dm/fastboot_tcp.c                | 180 ++++++++++++++++
> >  test/dm/fastboot_udp.c                | 388 ++++++++++++++++++++++++++=
++++++++
> >  test/dm/lwip_ipv6.c                   | 128 +++++++++++
> >  26 files changed, 1812 insertions(+), 310 deletions(-)
> > ---
> > base-commit: d778970a189b977c14f93961d7009f404d895b5b
> > base-tree: https://git.u-boot-project.org/u-boot/custodians/u-boot-net.=
git for-next
> > change-id: 20261123-submit-lwip-fastboot-v1-17d16b7bb919
> >
> > Best regards,
> > --
> > James Hilliard <james.hilliard1@gmail.com>
>
> Sent using hkml (https://github.com/sjp38/hackermail)
