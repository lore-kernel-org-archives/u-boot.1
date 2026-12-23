Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B83606A31F
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:31:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FTXORTux;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Mh1DZE2P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADADD60B97;
	Wed, 23 Dec 2026 23:31:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k-EM5oJILFDD; Wed, 23 Dec 2026 23:31:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 70B7460B9E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798068691;
	b=KVfjV3gtZ71P/TzVB3Ra3mF23u0dAhWCp13xTNmpeLUtU0cR3CsGomiGkxHIxQKcxasO
	 ecIRN1XJYKkx5fBTiIhIoP21KFq/OW5EBDkvPxFHhjbaladCVy+s+Z0MYAgb8IBXBEQpm
	 il/q7KDNnsvgGtG+9ari7JDnX9nPpYbAjrQQanN2H+g0+YP3rtlbR3viByACr5GSfUUx8
	 cto83eDoqK2MFNuKXJwzxykZ6R78sLphN88anHCQuS241LOmPYd6Zbf5pnyMguA9h/Kc1
	 6GExYo8hu+K47H3t+iIMM4tJUBzD7c2hsQVHUesHQJRiC7fndaMkC4E9QCL6rP+gJRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798068691;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SR/GCn558fw8aHQ7fU2mY1xuYZ0wJA1/NuNjEgFuSq4=;
	b=WrrTO+tORVIIwOBZC+ZgzArvt4rlUowZLtuyx03YOfi/P5SeE42bB5Ms6T4CH1BiTWV9
	 oXnz2K6TVtMogwFI3LUI0M9gvSUOxOfFjlmSsPUi8WVfwRgSV+z23rypNxDa1fA74mMcb
	 fgY2RLv/AQsd77Wdqee4KfLPNep7c7+M6usYhfgNMAnsxyXfjkpuGZBq01MGHqCmcT/Gg
	 CemLuCeg7y8ZQespxjzQpXvEA8/NR9Ssm5QJFlavSGi1k850IPXuirlGl7QUe/dgAUZ76
	 Hi12iTaoRIJQDjhWBIvi6Z+sATOpsXQ/HBBSx8GYxNGc+mtDy3X+BFvr5RHWTvspV9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798068691;
	bh=SR/GCn558fw8aHQ7fU2mY1xuYZ0wJA1/NuNjEgFuSq4=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FTXORTuxD+09tX1Kg38bFzORWpLzr7UydSsg/Ci9/Sw3nD9RYHNPtNvrPxsUFoLIw
	 4MksykwMUjo/eJhf344//lMasP69FlP81MB+VSZvwYBoxXGpMUKURsRT2Tj73FDvgu
	 7lIdMkq0KZouWr+SYXmTqILunU8qOR2vZvUuySpFAILmR2X6TdpKCw/PHi89Uwmio8
	 TwdrMj4X/6KLDS4TsptzaMO9DHpDlTgAr1WAhJHb6MCPExqd6kAAt6CPgqKHjG77TA
	 pOWfVar8jhXAAW7VHUvQWiEJW0ESS/7z57cca0bKYy1DLd18EuPLXpcRurXk6a8I9L
	 sn08XL1+lqs+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 70B7460B9E;
	Wed, 23 Dec 2026 23:31:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E8492A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 14C55810BF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TAsZmnwdowMQ for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:31:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1EF3F80E1F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=Mh1DZE2P
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1EF3F80E1F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:27 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-864d8135184so1292481a34.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798068687; x=1798673487;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=SR/GCn558fw8aHQ7fU2mY1xuYZ0wJA1/NuNjEgFuSq4=;
 b=Mh1DZE2PZGAYiDmI2v6oKjSjPaTBnipY/WdYA6cWYxPvhKfoETK80VK1T28bI+TTW8
 /PgSI3coYbiXYuAN1otnaNdFiZ04pof6o5tzcgFjAfjKhlyNIGNkBWe/rbI8yTtu+w/L
 08n/3XKSVQcZceU8E2YA+m8qXi9LmctYDFqWc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798068687; x=1798673487;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=SR/GCn558fw8aHQ7fU2mY1xuYZ0wJA1/NuNjEgFuSq4=;
 b=rTvp9EwZdnX+P1V2JJ1MMDUv81TnX8IW+CPmvFsz+IAztFBw93Ifsi2R5W+VTDlodZ
 EbrwwjCThOZR7uUN16bBV2ZZNA1f9Vlsf50BcUaQDtNvsy/A0HGI7WCRrvGHXRfLL4SI
 9+GMWD18ev6xRt4cWACXpel/J6SROPxdky2rTFXQwlLXOd2RLoIZQctAYBMmQ9Ll6kIc
 bOjo/E/GqN4ZHpYd7hIzwOV+2QNBhAXAxt0phZf0sb1cDYlqXRTJqS7Q1hM2slGuw5pm
 87vdg97Db26iGD/xjv+0gg5ricuyothcZf0oO65u//l84Snyydf3e0HzfXE2CPnAd+A1
 hYng==
X-Gm-Message-State: AB4q+uFLOOA8dQLdrt+r4vo78BdNgzZklaG42uGEqCfjmloxdKyPoNSB
 ucgiaqx7IjvUgFzeCQq97VJkEivrsnPpmfsiLTm61vxNK/T7TYHEtqI5UXqJor+q0hwDJD2UagO
 572c8MVU5gA==
X-Gm-Gg: AZFdTZfpO/sbB7Vtjlrji2nh0YU9bFxuWWBn9EEddR1vSFxGuSToP/nWGB8xlcm9Ubp
 ggCUvrXBxsCOnEvLWy68qmMkyRt7IfgtC5o9/u6mqsTOIRAxBJ8IlJ/oFfjRC1qksKdzbNQ1t5c
 oaJUZTVXViEODH/xRr/ncfYVhlCJuIfRpSQCIzcfUxokGxE84XGXTo1BZOATUxAChiwBCMYJ1dl
 xYUm7ygr+LNwR6FW2F/l3l5Bt4FU4OBTC6LBORW5M+LSzUKpKMoHR18fxYlZNKYGtrl+eqJuOSm
 RGEtSrozzSpQGgFD4o38h4v1kmfjdq0GGwbB86dpniyvwwMXYPgs0hgbekKWxrga0e8lebmUDLH
 vM3gel65PEuaVSrZVa2I+XYU6X1DRFzz/mZbF+5fNHOsdnSie5f4XJrLHrrCA0DsTnIXaPBPmRD
 pRWi9RWrfWS4UmTW/6NZcy5snTpa+v7qGrPa1uwVHg2Qg+K5zqTqh33T26trmGC7DCF5viSSXLU
 MHDJqenoJblvZ4q5m/BklXT8wgtkvGHxcNkmc6G1imKEWOJ3fPCzAGN4wk+03GjCSe2v0OuXGhv
 idlXEdLZBmW3LgYD5HtQf7iz9MRAf0wYPp1I3h3YDK6WNyoI7nWv4uxyEP44HY3bkfF/z3BjGDg
 AIvyi3CjikOoAZ9yMeafsK3E9IgPUAVg/abvB49UIRac6lH0H4DV3/uJZlaY12bcAKSgKFkVVqt
 75xRZi+T15SDBMbKjP7ucWEkB2dsMaQOb0tNp4so8CKfSFhY9V2rG8oX4ThNN/VTHR2XyyfdO/k
 Px8
X-Received: by 2002:a05:6830:25d1:b0:862:c62a:aa92 with SMTP id
 46e09a7af769-86683ff130cmr6231121a34.8.1798068687006; 
 Wed, 23 Dec 2026 15:31:27 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664cfffe76sm16191380a34.3.2026.12.23.15.31.26
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:31:26 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 1/2] CI: Dockerfile: Update to grub 2.16 for tests
Date: Wed, 23 Dec 2026 17:29:24 -0600
Message-ID: <20261223233122.1634052-2-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223233122.1634052-1-trini@konsulko.com>
References: <20261223233122.1634052-1-trini@konsulko.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update to using grub-2.16 for our test images. Also with this, switch to
using a tarball rather than a git clone. This URI is what the project's
release on their Gitlab links to.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
For any future "We need a patch", I think the best path is to include
the patch here and use COPY to include it, rather than git and
cherry-pick.
---
 tools/docker/Dockerfile | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/tools/docker/Dockerfile b/tools/docker/Dockerfile
index 3411bc0b67f6..9986a1bfa281 100644
--- a/tools/docker/Dockerfile
+++ b/tools/docker/Dockerfile
@@ -161,12 +161,8 @@ RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
 
 # Build GRUB UEFI targets for ARM & RISC-V, 32-bit and 64-bit, and LoongArch
 # 64-bit
-RUN git clone --depth 1 -b grub-2.14 \
-	https://gitlab.freedesktop.org/gnu-grub/grub.git /tmp/grub && \
-	cd /tmp/grub && \
-	git config --global user.name "GitLab CI Runner" && \
-	git config --global user.email trini@konsulko.com && \
-	GNULIB_URL=https://https.git.savannah.gnu.org/git/gnulib.git ./bootstrap && \
+RUN wget --retry-connrefused -O - https://gitlab.freedesktop.org/api/v4/projects/26558/packages/generic/source-assets/grub-2.16/grub-2.16.tar.xz | tar -C /tmp -xJ && \
+	cd /tmp/grub-2.16 && \
 	mkdir -p /opt/grub && \
 	./configure --target=aarch64 --with-platform=efi \
 	CC=gcc \
@@ -245,7 +241,7 @@ RUN git clone --depth 1 -b grub-2.14 \
 	make -j$(nproc) && \
 	./grub-mkimage -O x86_64-efi -o /opt/grub/grub_x64.efi --prefix= -d \
 	grub-core normal echo lsefimmap lsefi lsefisystab efinet tftp minicmd && \
-	rm -rf /tmp/grub
+	rm -rf /tmp/grub-2.16
 
 RUN git clone --depth 1 -b v10.1.2 \
 	https://gitlab.com/qemu-project/qemu.git /tmp/qemu && \
-- 
2.43.0

