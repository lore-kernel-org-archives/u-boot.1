Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEB7606A31F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=whbky9Y2;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=EeDReVsQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9AA47406EF;
	Mon,  7 Dec 2026 13:15:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lVrhp-5qcHGy; Mon,  7 Dec 2026 13:15:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ADDBF406E8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649324;
	b=ZLq8iWPo8j09F0iNneNT048shgdKajIoR9JAkR8zah28GzwpXDZbUTKwDLigiJqTsUEX
	 xnEbFAhDy8E5vT4rzuF1bAqebOY790Vb/iSUtICU9uNR9LHgyo6yh+c7IxFK5fwZtIBct
	 V39ZsjD29PbTrdQi24xhwgSuZ2Ac2VhdnNapr3gN3Q6ZplF9c04geu7xGxtqbgYF1fisc
	 jkL23xWsNs1OVh4ulKgAh65WNUEd0p3x8S0O3UxBk2rNpVtiQRgqDkKdSdunewpLRpchC
	 YEIvgVLmDSvL5gY0hd6GL/z3iK8DQTCo3EPcHEjxs4sR1MLwRRqp0QuycPeUQXmssQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649324;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CkHsrD3EyhuLsueae5His99fKMy9LRJP9I5t/pnkXcw=;
	b=TB8xJwJxlT2fa9psj0VEaOg9Y+xwskt367zo6Q/W6/ls9GcYQG0saRd0w89hpdKGbPtS
	 Zd+/pBD/q0RtSNWudSIi3ctqvjkTAr7OjbidwKDab9zjQZ9Imcj8mqaMJ06juJxHgUyHM
	 yKr4K8twq5SPHjioKHGdDBX7kQk7gmIAUX+WjH8mmQV2FqYvktygnLeknEolTTvFhTrsf
	 EvOPqWP9ekoHCknW17x0MrOrArqsezz+VIOh6hT0CqfunWMoIsBdFu/InR3xh+Tdahi82
	 SJVCml5TBIMPdhDCCeyaXYZmjPfbZvEh53//DDtAU/vSkvwqJKBfZRlI3ZQCDykItEA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=EeDReVsQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649324;
	bh=CkHsrD3EyhuLsueae5His99fKMy9LRJP9I5t/pnkXcw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=whbky9Y2oYFDhF2k7q+NELfhhnDrHtb/2AwvyrjPIQNWgrvPYgcy6Me957G3YT9WS
	 GTWfpHQqk+WUCHNchdtl3n9l8qHJsQhVgmQYCZcdFrZ9Exn1+t6L519yYVxFGTx1Rq
	 8IcwqL9wy94RGUbQk9N/kv+Ov7/GnwKZK+GtMvl3gdnU8zrnC/eq18H3SzjG+dgQfi
	 7+ZjYcRMVwaBcy1mCDpqKdm0vez8+nDIygt6D5u1Xuw5GMckC32Gof5gQqVXUFYDeW
	 68DH6Tg7+2sDjsVd+smQ8eRhZTACDabqwvjYlq/oTY26GyCPy8sp3X4OD6jcotVtsn
	 Larj+zhbymQkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ADDBF406E8;
	Mon,  7 Dec 2026 13:15:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3DC63325
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2671A40637
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ym13PaB085hV for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 07:35:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A1DDA40639
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=EeDReVsQ
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A1DDA40639
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:21 +0000 (UTC)
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 9BD6E3F2B3
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 07:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796628919;
 bh=CkHsrD3EyhuLsueae5His99fKMy9LRJP9I5t/pnkXcw=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=EeDReVsQ/2lODoRSVUKAKxHeBBH58msmZ0hFMJBYcBQjNCwS1ZOFwez85ifhyd4wX
 3jYXq2CgRKUm367FYCpV+W/MSh425fVlHDAUGGnbC4aJV6aJ5xImpyXrWibS1W6Y53
 T30/UVBSMEhV0g1r/mFfGzNkm4QHrs9C2XAP+Y4T5rUikvWVTIRIlRMAuOH9Ya3bpt
 9y0pWzRpkvDHbNqxesHcDqofXiH5lUyOpmJyCy4z4XQx+DWjca854Q4sSruR/hCwhC
 OdqMPjV6Ybk/d7Sz3/6ThSLwAhS1MtzFVu64oH+IMi2qPXUiuFLT2IzdHoJZ26RBuP
 i3otENFuW5OSuAd6ym32DZOWBdqDc/yqn+/PSCYapY8yq4XUBTSsFvxLtQ66VmH9ml
 6L/03JSPcOTTPEdNx9avRMNw0QUxkAFIE8OMkUV9tkuTtliJe/wMSvjpnr1W2l/Bz8
 iRz4rdHohxmeRvv3bC/yeWDAfc10FQBah21ZaJfpTMYrDeKqx/VaVGAFe/+OychLRv
 xxH97kGzivtAHkqixpieEq9ax7ITF1BKBCPUPBd2h3I6+RRwVkczXJPo24lMHm1jPS
 +Z5e7EmteLNdnLcrk3aEmA03grtcOBv2ZxeQaQrVPPCopFCAPdB1UsW9Bw/y2uAc76
 brCsh18vgcbtl81YyFZo8W7c=
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b40b011aa4so4428939a91.0
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 23:35:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796628918; x=1797233718;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CkHsrD3EyhuLsueae5His99fKMy9LRJP9I5t/pnkXcw=;
 b=2SIHkarDuCeP0RGZ/jqTndapbudr8jRc0L99161stgNx5OstJ1OHpHuilcFxhuyorx
 9GR6nKVX1RGfsMChaCVoBxZ2RBnNLYkHb+iONCnUGz/+l+lxvyWaRRYJ2Vv3tK+pIqXs
 GPom1EW2lwAqD9ONp+RgpdKcynEX57p4alETCcgy8+PM7p8sB2ff+G8ypYOaaTBZLxS5
 2JyRSp3pg9jM2ZE8lP1CC/UF8WRe3TrTAXX7qG7l00uXi8PTbmV3iXMGB8ddOmLkGfni
 yE+LNIB70nfBt6l9vFvWaBYkiUU9GQVhyj63EnZ2voPv0OpFGbpU+PuaxCjHgeNAiHyZ
 Wr0w==
X-Gm-Message-State: AB4q+uF8h0QKlxYXTi1MZf/PfdP0avHNhehus+PO5NjxeRedypAEYR4O
 OTs6kX0XBnxKDKG24cvtEPZlxSV6xuWKQvhTN00uoewWw1yH7PGXMQXV4ukSdAGKWcRpYG8NJc7
 YjGhS9E1YG5NqXv4n2ptFba19LtUSuH3aBdYg0w1uJxMjqC8pk31DahO8RFANClfNJqFe6CLLuB
 JDl9CUCy3jcvhnPmqtRw==
X-Gm-Gg: AZFdTZesQBtkKi3vqXNyZlw2OxEO6WmsPLIBPryNaq6sZo6vwuPMWkfe8QbWQsY7Eil
 ABf1eYEJzhc1UMozBnXm0sjcVML5fcaLb+hiCgIZQnSX6iceLUVxKBrAJRT+h+N66TZlALApNg6
 ZkumcTLMzWs6brU5Pr3mvmq7KAxjdCYyvl6TIRdCdABsO3GA0swrcbM7G0qC+Enxj4OPA7Kteuy
 94u4DDs7nxChcJKBMSGsAzIvciOS7TC4wJU11NTL9wSA27LBK/ZADOYLJGHuweGd3Cx+CnoPkdw
 WoZtTXs3niXxWIrowjJ1af6L44GxS6FY3pLE0LuZmwb64i5na3kJj1EXBJNDUhEllzPFmUhUW8I
 dpZz97Gasv+6hAuBHn9lxPcsvHCm5tH41uRrdEXS2DPQtHqLw7VHqOA3d3SW/mJzl616zXdpOh5
 jG3MUnHQl3omaPHWE6OuC0ObV70ruYafr2zYVGzPEjrEn0RT9PfJBM0zYd9dAZY2evbu1BInw9U
 Iv33x+6
X-Received: by 2002:a17:90b:1dc1:b0:3b3:b453:2453 with SMTP id
 98e67ed59e1d1-3b5e067f4b8mr10059324a91.37.1796628917746; 
 Sun, 06 Dec 2026 23:35:17 -0800 (PST)
X-Received: by 2002:a17:90b:1dc1:b0:3b3:b453:2453 with SMTP id
 98e67ed59e1d1-3b5e067f4b8mr10059306a91.37.1796628917305; 
 Sun, 06 Dec 2026 23:35:17 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-d923-ff43-a2f6-7089-d868.dynamic-ip6.hinet.net.
 [2001:b011:3808:d923:ff43:a2f6:7089:d868])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d486efsm21210359a91.9.2026.12.06.23.35.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 23:35:16 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 0/2] video: bmp: check the position against the display
Date: Mon,  7 Dec 2026 07:32:14 +0000
Message-ID: <20261207073239.178366-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series stops video_bmp_display() from writing outside the frame
buffer when a bitmap is positioned off the display.

The function clips a bitmap that crosses the right or bottom edge, but
the clip mixes int coordinates with unsigned long sizes and assumes
that x and y are neither negative nor beyond those edges. With x beyond
the right edge or y beyond the bottom edge, the width or height ends up
as a huge unsigned value. With a negative x or y, which is used as is
unless the caller asks for alignment, the clip is either skipped or
leaves a width or height larger than the display. In each case the row
loops can then write outside the frame buffer. The position can come
from the arguments of "bmp display" and, with
CONFIG_SPLASH_SCREEN_ALIGN, from the splashpos environment variable,
and neither is checked against the size of the display.

To see it, start sandbox with -T or -D, which gives it a 1366x768
display, and show an uncompressed bitmap beyond the right edge:

	=> host load hostfs - 1000000 tools/logos/denx.bmp
	=> bmp display 1000000 5000 0

On a build of main with CONFIG_ASAN, the second command ends in an
AddressSanitizer report of a faulting write in write_pix8(), with
either device tree.

Patch 1 checks the position before the clip. A coordinate that is still
negative after any alignment is rejected with -EINVAL, since clipping
at the left and top edges is not implemented. Otherwise a position at
or beyond the right or bottom edge draws nothing and returns 0. That is
on purpose. For a bitmap of ordinary size, a position exactly on the
edge already drew nothing, and expo does not check the position of an
image against the display: the graphical boot menu puts the U-Boot logo
(CONFIG_VIDEO_LOGO) at x = 1165, so with an error return
"bootflow menu" fails on a display that is not wider than that. I tried
that variant on sandbox with a 1024x768 display. The clip now compares
width and height with the room that is left, so no sum is formed that
could wrap, as it could where unsigned long has 32 bits for a bitmap
whose header holds a huge width or height. The kernel-doc of
video_bmp_display() describes the new behaviour.

Patch 2 adds a sandbox test with four placements: beyond the right
edge, beyond the bottom edge, a negative x, and a negative y. It checks
the return values, and that the compressed size of the frame buffer is
still that of a blank display, which is how the tests in that file
check the display.

One case changes in a way that can be noticed. bmp_display() only asks
for alignment when a coordinate is BMP_ALIGN_CENTER, which is what 'm'
stands for. So a negative splashpos coordinate, when neither coordinate
is BMP_ALIGN_CENTER, reaches video_bmp_display() as is, although
doc/develop/splash.rst describes it as counted from the right or
bottom. Such a position could write outside the frame buffer before
and is rejected now. Making it work as documented is left for a
separate patch.

Verified on sandbox built with CONFIG_ASAN: without patch 1 the new
test ends in an AddressSanitizer report of a faulting write in
write_pix8(). With the series the test passes, the "bmp display"
command above returns 0, the video tests pass ("ut dm video*", 28
tests), and "ut bootstd bootflow_cmd_menu" passes with the 1366x768
display of the test device tree and with a copy of that device tree
changed to 1024x768. drivers/video/video_bmp.c also compiles for
mx6sabresd, a 32-bit board, without a new warning.

The series is based on current main, 3257d2b37be.

Aristo Chen (2):
  video: bmp: check the position against the display
  test: video: check a bitmap positioned off the display

 drivers/video/video_bmp.c | 12 ++++++++++--
 include/video.h           |  5 +++++
 test/dm/video.c           | 27 +++++++++++++++++++++++++++
 3 files changed, 42 insertions(+), 2 deletions(-)

-- 
2.43.0

