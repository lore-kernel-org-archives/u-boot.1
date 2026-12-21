Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DB4606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A3pOEgyl;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=UWZmeNMz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5414A40613;
	Mon, 21 Dec 2026 02:54:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VE68e0deSQHI; Mon, 21 Dec 2026 02:54:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 04C97405F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821683;
	b=Wqz542aXHrfBvnQfg7ZJ1pkxQT9+eE6YzjQMP0al0JQi2K+OKI+cOfdE3EWfZRsbKdUu
	 orUPhfkBhrTz6iPWvmO98PIjHXKNxEs2W0sMzlBgnAqwWRurDWrzPIezEN/SbfRWRN71Z
	 MdVgG0iF0uGf3WUfs1cpgDOmC3j+P+tdSR8uK6V/BlorJmyO80+wLSldt0NG0kgo1+hYE
	 rhdTeAabHfprVNDCvT/H1LZUqSHcJ39/dc+HayooI8vEO7Mjeu7eISpsZGmEObxsQrjma
	 DRPw6/+/rUvWkZMZ66bz8rEUB0Z+LZU8RW3pz/auuez7VvR5/rpRfslOAQfDMQhe2PQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WKo02mhYChMdYrV0SHMgpaCVLNX2C3aPW2kDGvYR6JY=;
	b=eBbbqCjFdEpRVSbiUUOUQ2KdXON6IrZcYT+7MWtZ3FjGGSm+ZHsJYqUXKtJA4aKSXR6r
	 a8qef0g2mdl8+/cH5lDkgVT4niJehKX7lq1Ix0A/WZN3k2rMsvSL7IUVnJgshHcuvOoQq
	 om0Ught4/5wltPv2QMWvOXXDra1qyy8Ja2dlSfosy8v/MXrJjJIoTHBf6XYaldfHXm3ry
	 BldjaaNwU6HncnQKjt1UxwSc7X6rx5+KVeAlJCLJJIjQ4rw0jOlUqjlyJKgjBr+q3CUaL
	 iq7txEciVlevBvq4eVOHOd9MdMEI2/Y8prdxrw1qKGy/76SuYHwj5ubsGyovF2pOA0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821683;
	bh=WKo02mhYChMdYrV0SHMgpaCVLNX2C3aPW2kDGvYR6JY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=A3pOEgylKul+u7O0OE16sWrOTiR32MzeERQeP0CylyCGez8j67sRaXRfDCA1l3EQ2
	 ocpZvPI3ofKamlY1YnbO3u0r09MpL9gLyteIB7yyO8IB760urqofZP89uyp52di2Hm
	 Qe0pR9FeyZzTtg7PGdyyISjFIqYfxc4gtpMyfaN0GMnxLnnTd6BPPzy9pjvnxyXW36
	 Tj2IuJng63I67fmM6RD0GPE6lMg+P8Vl4OqeLQyWGFh2ru4/FJdi/88Dit3uhmsNeY
	 m/Ta+UoiJ2ID04jHZlaP2r1PegEGasHq74EDl7V58TJrk1ZR+GApgQySooKaYuF5ZI
	 1SG2hOm5ZvwNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04C97405F4;
	Mon, 21 Dec 2026 02:54:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A914DA6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:48:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 394B4400E7
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:48:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gkm8dpRdXv_O for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:48:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D028A4006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=UWZmeNMz
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D028A4006F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:48:09 +0000 (UTC)
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 172EC3F699
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797821288;
 bh=WKo02mhYChMdYrV0SHMgpaCVLNX2C3aPW2kDGvYR6JY=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=UWZmeNMzkmZvn+dirZXrMdaPJC36kvjhoXJbdnWuO1178e4ORoVnjKndvhnwHrrRR
 pE66xPnO5gS5vUP991mtBXRus4I0L8maiVsBHoUK2mTbu8LOG7mHEh8xGqLXR6Vs45
 bx3aMeEWYW+FwLWyDLh1MUlvTDiaZAhjjP3gpoOqoUr5k9Y9ylYhhpzn/rpjyfFG9h
 U8B0xLnolIYgJ9GzGpkz/vN1+Zb7AMShGpcNFmTFJ0t6mtbyge9AGjglyO+cWhlvzJ
 GCxy6BJqaadLAUrgBqnD2xc4Q1o+YBXB6uR8VnIKGdljwyPt+Nue8gpspep0vostSx
 A3QbIG/StqS0UQk/xbIuVMQ5BRjxQ/nGgurK2+2v6wNQoRD7MvfKsH11WaOHgkZfCl
 jJtm7stCKAeQkCLGAvJ4QoFho6aYRF2ermCMPMEeeAcoVn67fXdv2rQ0WAY+qcxeN5
 Z/gBKr0OD+QT2I5NolEZC4PLbEl1UEa2CXUkVWZdqSKod2TkfxHB/o1Ci4pimwfeje
 RECYRWEMFuGsr7Bt9CaZV0Ru3qExwwTVQZCML7Girmce298AFZ4gI1fPrrX4BL5S9N
 Fy7BAM9D5WqfD45ijzQxZ6KqRjWIGdi2z+jErpHhSa6LXYlxniCaH1thcI6De1SYTo
 Ceqyo+OCS42dsMDL5qXC/wmE=
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b94b4d05a7so2805708a91.1
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:48:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797821286; x=1798426086;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WKo02mhYChMdYrV0SHMgpaCVLNX2C3aPW2kDGvYR6JY=;
 b=Cgd14qiq8sRVuzW8rHweKjHUt/VbEkDbRaQJa9Rw+rKXxoQENSUkyEuNWDtIGJn4zw
 hv6evldNBvMiGguK0bNjtzWhx+ozuUKFOS2bPIfKpgQBCpQqA/Eay3L4DhKqvcgNuz9+
 T4JtsGF7h2+vI6VOJF0PRdMzMMz0ntUJCNDleWD5PGtHrMnHrgR7Yj9K+PlxVYc7j9wU
 oms3HAkQ1Gino3NcqZoBMWG4kg61xO37HyIS8byIB2zSq9uD3cmDQkymdK73JeNJ1ha4
 rnfaMSuUavH77qzLYBwMgKmt/z7FB4Sj6BftSr1yRogabZmGsFtv8LmiKhfof2xPB9i7
 Kj2w==
X-Gm-Message-State: AB4q+uGv8/SRUdmylpAXjPaS0oTJ18zWdMvc8sH5afpM8DYT7D+KWD7W
 m6iu3uTlMzLhBlCoFq+f0cBclStDDLYQcvjnCPUWoMvwlpdSBvi+jn+Gd0X8+JhLYFIjDrdZuYt
 qTXwRuryTl/mJNFtCCxQn10TXBcIfRrgO+SbZ2kNQsttPt9gvb10dJyws9xov3dpWFjL7Y8bq83
 q5VG17LF6IVuiYhA921w==
X-Gm-Gg: AZFdTZcg9wARyvaE8EA3vVwnRMGkm89TYtUT2C7aV+aLtgfGW+pxujh2CQvP9mIqJ+1
 GYBOoFYXeEubPX8knguQG2rirK/M80FnnsvB/743CW4ro7wc77LKvXI0LLLwQ5BE7rvpXuYolgj
 lb7aV1tcmFjKdwzpVunxt9o1Q5fMsw3PfBbuMV+OoTTdQLVirkPgrWIebluaASfp+Z1v9Qzzmp7
 Q3L4QFgHXOspdFCnDtMD78Gtc3yt8uGSGEDsk/NV15gezAhSfeRQ+PYsVv7NQLO6CS0y2H1PQUW
 MqY/hlbtRDt2rEwMfSkhHY719fPBTvR+qDyyFrc8W4uyUbteMtwaQxpoZCR763dgy9qfwj/MgXL
 Biy5lrkYw2n7jmkILp0iv8EC3PmxIUlCGPe+HiO8z5RXrSQVsMkV3uF4/lY/g5Gsgay/72H6ZI8
 L0iATS1KI1+EyX5v4u/6QrFqdkTJkZApROMNCDlCIXk3CnUfOC0KOzFbmp1Sc6eQgYiXzybaA=
X-Received: by 2002:a17:90b:1846:b0:3b9:740e:bef5 with SMTP id
 98e67ed59e1d1-3b9b6969662mr4285353a91.49.1797821286407; 
 Sun, 20 Dec 2026 18:48:06 -0800 (PST)
X-Received: by 2002:a17:90b:1846:b0:3b9:740e:bef5 with SMTP id
 98e67ed59e1d1-3b9b6969662mr4285324a91.49.1797821285317; 
 Sun, 20 Dec 2026 18:48:05 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-065b-a9e2-1ed2-5839.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:65b:a9e2:1ed2:5839])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db565easm6916530a91.3.2026.12.20.18.48.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 18:48:04 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>,
 Alexander Graf <agraf@csgraf.de>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>
Subject: [PATCH v1] video: copy each change to the copy framebuffer only once
Date: Mon, 21 Dec 2026 02:45:26 +0000
Message-ID: <20261221024544.75501-1-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 02:54:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a device with a copy framebuffer (CONFIG_VIDEO_COPY), video_sync()
copies the damaged area to it on every call, but it only clears the
damage when it goes on to sync. When the rate limit of
CONFIG_VIDEO_SYNC_MS, which applies with CONFIG_CYCLIC, ends the call
early, the area that was just copied stays damaged. It grows with the
next change, and the next call copies all of it again.

The video console calls video_sync() after every character that it gets
through putc(), and scrolling damages all the rows of the console. So
once the console has scrolled, each character that follows within the
same period of the rate limit, 300 ms on sandbox, copies nearly the
whole frame buffer, which is 2 MiB on sandbox.

Keep a second bounding box for what has changed since the last copy, and
clear it after each copy. The bounding box that the cache flush uses is
handled as before.

On sandbox on an x86 host, in seven runs each, "pstore display" of the
three sample records of test_pstore.py, about 12 KiB of text that is
printed with putc(), took 3.4 s to 4.0 s and now takes 0.20 s to 0.25 s,
against 0.13 s to 0.20 s with stdout and stderr set to serial. md.l of
1536 lines took 1.7 s to 2.0 s and now takes 0.8 s to 1.0 s.

dm_test_video_copy clears the copy framebuffer behind the back of the
uclass, prints two lines and syncs. It expected the copy framebuffer to
hold the logo and the two lines that were printed before the clearing
again, as well as the two new lines. Now only the area of the two new
lines is copied, which is also what the test gets without this change
when no sync is rate limited, with CONFIG_VIDEO_SYNC_MS=0. Update the
comment and the size that the test expects.

Fixes: 70dfd674782a ("video: Use VIDEO_DAMAGE for VIDEO_COPY")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
Found while looking at why a pstore test timed out in the arm64 sandbox
job of the CI [1].

On the parent of 70dfd674782a the pstore command above takes 0.26 s to
0.39 s, and on that commit 3.4 s to 3.8 s.

On an arm64 machine, an Apple M4, in the CI image of next with the
container limited to half a CPU, four of the pstore tests that are in
the tree take 4.4 s to 19.1 s without the change and 0.2 s to 0.7 s with
it.

The whole sandbox run of test.py, with -k "not event_dump" as in the CI
job, gives the same results without and with the change (1464 passed,
224 skipped). One run of each took 9 min 18 s and 7 min 47 s on my x86
machine. "ut dm video*" also passes on sandbox64, and on sandbox with
CONFIG_ASAN. Built for sandbox, sandbox64, coreboot, chromebook_link,
pinephone, rpi_4, xilinx_zynqmp_virt and qemu_arm64.

Moving the copy below the rate limit in video_sync() would be a smaller
change. I did not take it, because a call that is rate limited would
then leave the copy framebuffer behind until the next full sync. 20 of
the 27 tests of "ut dm video*" fail on that, in video_check_copy_fb().

The x86 boards that enable VIDEO_COPY go through the same code. I have
none of them, so the effect there is not measured.

[1] https://lore.kernel.org/u-boot/20261218161612.GM3263933@bill-the-cat/

 drivers/video/video-uclass.c | 23 +++++++++++++++++++----
 include/video.h              |  4 +++-
 test/dm/video.c              |  8 ++++----
 3 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/video/video-uclass.c b/drivers/video/video-uclass.c
index 22183d00d97..9f4adac1374 100644
--- a/drivers/video/video-uclass.c
+++ b/drivers/video/video-uclass.c
@@ -426,6 +426,14 @@ void video_damage(struct udevice *vid, int x, int y, int width, int height)
 	priv->damage.ystart = min(y, priv->damage.ystart);
 	priv->damage.xend = max(xend, priv->damage.xend);
 	priv->damage.yend = max(yend, priv->damage.yend);
+
+	/* The same for what is not in the copy framebuffer yet */
+	if (IS_ENABLED(CONFIG_VIDEO_COPY)) {
+		priv->copy_damage.xstart = min(x, priv->copy_damage.xstart);
+		priv->copy_damage.ystart = min(y, priv->copy_damage.ystart);
+		priv->copy_damage.xend = max(xend, priv->copy_damage.xend);
+		priv->copy_damage.yend = max(yend, priv->copy_damage.yend);
+	}
 }
 #endif
 
@@ -476,18 +484,25 @@ static void video_flush_copy(struct udevice *vid)
 	if (!priv->copy_fb)
 		return;
 
-	if (priv->damage.xend && priv->damage.yend) {
-		int lstart = priv->damage.xstart * VNBYTES(priv->bpix);
-		int lend = priv->damage.xend * VNBYTES(priv->bpix);
+	if (priv->copy_damage.xend && priv->copy_damage.yend) {
+		int lstart = priv->copy_damage.xstart * VNBYTES(priv->bpix);
+		int lend = priv->copy_damage.xend * VNBYTES(priv->bpix);
 		int y;
 
-		for (y = priv->damage.ystart; y < priv->damage.yend; y++) {
+		for (y = priv->copy_damage.ystart; y < priv->copy_damage.yend;
+		     y++) {
 			ulong offset = (y * priv->line_length) + lstart;
 			ulong len = lend - lstart;
 
 			memcpy(priv->copy_fb + offset, priv->fb + offset, len);
 		}
 	}
+
+	/* It is copied now, even if the caller does not go on to sync */
+	priv->copy_damage.xstart = priv->xsize;
+	priv->copy_damage.ystart = priv->ysize;
+	priv->copy_damage.xend = 0;
+	priv->copy_damage.yend = 0;
 }
 
 /* Flush video activity to the caches */
diff --git a/include/video.h b/include/video.h
index 8e4c1544e56..c60673a1845 100644
--- a/include/video.h
+++ b/include/video.h
@@ -90,6 +90,8 @@ enum video_format {
  * @damage.ystart:	Y start position in pixels from the top
  * @damage.xend:	X end position in pixels from the left
  * @damage.xend:	Y end position in pixels from the top
+ * @copy_damage:	A bounding box of framebuffer regions updated since the last
+ *		copy to @copy_fb, with the same members as @damage
  * @line_length:	Length of each frame buffer line, in bytes. This can be
  *		set by the driver, but if not, the uclass will set it after
  *		probing
@@ -124,7 +126,7 @@ struct video_priv {
 		int ystart;
 		int xend;
 		int yend;
-	} damage;
+	} damage, copy_damage;
 	int line_length;
 	u32 colour_fg;
 	u32 colour_bg;
diff --git a/test/dm/video.c b/test/dm/video.c
index cc854d0e042..1615862889a 100644
--- a/test/dm/video.c
+++ b/test/dm/video.c
@@ -722,9 +722,9 @@ static int dm_test_video_copy(struct unit_test_state *uts)
 	memset(priv->copy_fb, 0, priv->fb_size);
 
 	/*
-	 * We should have the full content on the main buffer, but only
-	 * 'damage' should have been copied to the copy buffer. This consists
-	 * of a while rectangle with the Denx logo and four lines of text. The
+	 * We should have the full content on the main buffer, but only the
+	 * new 'damage' should have been copied to the copy buffer. This
+	 * consists of a white rectangle with the last two lines of text. The
 	 * rest of the display is black.
 	 *
 	 * An easy way to try this is by changing video_sync() to call
@@ -738,7 +738,7 @@ static int dm_test_video_copy(struct unit_test_state *uts)
 	vidconsole_put_string(con, test_string);
 	video_sync(dev, true);
 	ut_asserteq(7589, video_compress_fb(uts, dev, false));
-	ut_asserteq(7704, video_compress_fb(uts, dev, true));
+	ut_asserteq(5288, video_compress_fb(uts, dev, true));
 
 	return 0;
 }

base-commit: 901903cd41243df6d3c0a724cfe50d504e87ec3b
-- 
2.43.0

