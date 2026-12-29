Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF07606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XkgHcprk;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Y2J/yOyu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B33AD403EE;
	Tue, 29 Dec 2026 19:54:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n6uUiY8TJUCC; Tue, 29 Dec 2026 19:54:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D27BF40478
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798574078;
	b=Jqexnk3GYkcs9Pzbj8eX6Q+WgprnNmRMvSaDguRUQecXaMCq35ZgqXKHKnptAoidBwVV
	 hxMNX9zpQDexlIC5VzqBUpG9CjN0uCGDtSJ81q+jPvcpy9oByqlOcF44clHyqANk41/UA
	 BdBm82FDhM+4WUYbY0p2egeTs0QAFuNQcZTwItnoDoI9GIB9c/DQ5QCBzuPqnD5Cf9UZr
	 movJwV3NCqInFkyQ/6K46m1/RxlPEBUO73JCUzcOS7ws55LtfvSlI+3fp9Np2vA3XVQOC
	 Xwe8oQNY/qC8s9V/J24aUHifkTuSUyJDELm9uM+eGFeyORCUIlUosEHmj34o6Vj3iag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798574078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Jkkwjxr1g9qy7nwD0WI7spsxf81vGt6mnNCYFVw/whY=;
	b=hY4CbCXuAE8BhpWypAB28+I0IO6R34jDMHv15Mc8Y8mKf5bOYneI+cOrQdq6mvpKUCGi
	 QiDXTnI89C+ySewcuTigW/RFT9JugFeMJVfEhMqZJxOZ4xryZZTcJBj9YSnFiRr/b4+Nj
	 cfFHZO9FWTSlUZpC2JXzd9/i2UvgOabmqpHuDVKUL12yPDBQZM9eOR0W3vdy4BIQ38+Tb
	 cFxo3oNc0ff+xCN53cmg2KNn5TQ5lhGMN9LQbs1Eyr9sslZrzgWeh3eq0n9aonk5gHWZk
	 mU/SdpE8aXiqdeyJxE7q9qnmOSd8RAo5VkODMYNmMfL+Ck8UFQUMgdhgWe/ZLHgIa6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="Y2J/yOyu";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798574078;
	bh=Jkkwjxr1g9qy7nwD0WI7spsxf81vGt6mnNCYFVw/whY=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XkgHcprkIH4brAyhh+eTIsHIImiQeqnLc6Auyw3TaWqOPADhmvYYyLwjHSe+QMQYX
	 02j/y7vAPoktj3wLxhvHX4RgKZg7sokLnyrrEClXVw1XI1zhqZxrvB1x0UKjRCpUaX
	 Z+WTxhcLZaoGY/+ltzbc7WZBUJLrTRwlKVMWLQw5jpMzBtXGGPhD8BNcoLJMTTiB8y
	 YDkbVkwIseExzO+G8aZST+3W8yPqS/K109LCF6FFg6dTTVpHIjlVUR8e6SPhSlCtdV
	 UKgX+isz24636bQpTz5WIPoUMSUainNBESeNo0/v4OJJk9wdiHCGqL5G5LRBfHAilM
	 fY1jqRyBGf3Zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D27BF40478;
	Tue, 29 Dec 2026 19:54:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E0AA5A0F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C52B44046D
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oued9jHgaw8g for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 040F2403EE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=Y2J/yOyu
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 040F2403EE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:30 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-48ed0b68895so4231984fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798574070; x=1799178870;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Jkkwjxr1g9qy7nwD0WI7spsxf81vGt6mnNCYFVw/whY=;
 b=Y2J/yOyuIXHTxdrnScwythm9D7yjgk+XtU/7HvlohzIhvwOe8iyP4OVbvWJzClcDM8
 tTHtLGmNIoYVkxH/L/HUGRjginnJugU+Ht8DqfbaO9Sxt52Kz9xPgfO2KaUXXQiZOJnS
 L20jUI3P89+QeeiPdVRFQPdKwlzxlU9gmZrkM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574070; x=1799178870;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Jkkwjxr1g9qy7nwD0WI7spsxf81vGt6mnNCYFVw/whY=;
 b=f40gf/AGzuUJKIrVI77gkskQK5vNeeff0FU0EzaP3egDXgiKKNYqr2368mT2b7DRFn
 vau8mmCYk5v3pgBgxCg7fazgdwXu/sYsViqjRZtGNbGW0wVAXU+irOAgy+4zCQ/KwfBw
 fiUS5jF3QVVSDCeFIZxsJgQLZBzjfypFfBwvhTLhh6H25jr9zlnn4+4rKtLQQRNIL4sw
 ULa1bTUht3hIsjSLfKxvePBnFf5tCcKhioEmKHzBxq0wgeX322qqDB/pXcoHNRlTDOwf
 CIGyGS0NwUx8oCIEJOIMmaWgX2FRO2RVABbW1CrjcuNpQ2BDB36PXdEI8HM4hwWVu7/h
 Rtpg==
X-Gm-Message-State: AB4q+uHCVUckSMX4/azy6Ecx0k2R10SRuTt7rS0j6U4oIi1ihYBo5e58
 T7mH0N7xhawD+LgXBPU8X5haOhAPs5ULY1NPMcrMH1LFmxYMIaHaUd5Q5iHTg4qy3UUvGVOyH20
 Hb4GNP6MYQQ==
X-Gm-Gg: AZFdTZd7pZVMpLiqOP4NGMMkjGMbPoqGGFOgFXQTCAQ907HkhISardC94/sNaP3ZNRd
 KyADrw6p+VbKmnDS6CztWcF1I6IQ+3lsUGH1cxe5efUN3NhOXtTeCg+A0kMX0rH3wYb9vxhsGo1
 HXNiRSNvmbgSc0CiTn3VkH+w5ICE0RbR2h9vXJdjy4OaxPyDz/9vPMC8E1Y8WzqMl+qZlrRLdHH
 FXWd99WyvM6Q62u44Gcunq6zS1n6Vxm4j5rwUyP/d0ge+a5kn2VDUOwJHo47nZvpaciYn8LZ+AI
 F3z2jbalPG44FWOYd8copIJUAdk0wkj/K071NUhQWw+MjPNzr91G5tK5BqEPjRUNizgiQIbjraQ
 /lWJUeqgks9koBr/kuje0IBFRQTMwNAj36HxoRmWl4UYRzK9nHtPIomDCb+K0Of9yMNEQSJwpGb
 JoBpAp61zL9Isk7qfzOfkC6op1jQLm5HMowAweRfTX+jvQW63vL+7BaL77U+/bI26HqsEX4cNz8
 vorkMgcVXpQ80n+sZo+/HtiEqXItduW8yKEIPFrW8LR3cgn5EnUbQuDo067mJ9lV38tGjLW+eYK
 VPRX2Wm0pUUWS97clw3dlzfdqQEni70IJIVJzHqlswAtPCNhy48DHSxHZntUa/i37TeeqB8vQ+4
 kc3Z5TIIPmpN2TO8YI9jui5Jp8rD8CpGeAa+7bbfudkfkmlaBAegJfb9A8FEtSC2bQUNREmlpH4
 RyRY8MTpi0da4MpBbFwmStv0dngiVrhm6v0rXWCqALEdGfDwxpbgfJqw/6cfLotcafRNojFG2JQ
 6C8
X-Received: by 2002:a05:6870:1b86:b0:515:69a3:736e with SMTP id
 586e51a60fabf-51a7643f0c1mr19689530fac.19.1798574069684; 
 Tue, 29 Dec 2026 11:54:29 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-521d45e3e31sm15730090fac.16.2026.12.29.11.54.29
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:54:29 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 3/4] doc: build: docker: Make using buildx a section itself
Date: Tue, 29 Dec 2026 13:49:25 -0600
Message-ID: <20261229195424.4023286-4-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229195424.4023286-1-trini@konsulko.com>
References: <20261229195424.4023286-1-trini@konsulko.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To prepare for documenting other ways of building our containers, make
the note about how we support linux/amd64 and linux/arm64 part of the
introduction and then make the instructions about using "buildx" be a
standalone section of the document.

Signed-off-by: Tom Rini <trini@konsulko.com>
---
 doc/build/docker.rst | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/doc/build/docker.rst b/doc/build/docker.rst
index 791eb2156173..b3bc75eaedc1 100644
--- a/doc/build/docker.rst
+++ b/doc/build/docker.rst
@@ -1,11 +1,14 @@
 GitLab CI / U-Boot runner container
 ===================================
 
-In order to have a reproducible and portable build environment for CI we use a container for building in.  This means that developers can also reproduce the CI environment, to a large degree at least, locally.  This file is located in the tools/docker directory.
+In order to have a reproducible and portable build environment for CI we use a container for building in.  This means that developers can also reproduce the CI environment, to a large degree at least, locally.  This file is located in the tools/docker directory. The docker image supports both amd64 and arm64.
 
-The docker image supports both amd64 and arm64. Ensure that the
-`buildx` Docker CLI plugin is installed. This is often available in your
-distribution via the 'docker-buildx' or 'docker-buildx-plugin' package.
+docker buildx
+-------------
+
+To build the container with `buildx`, ensure that the `buildx` Docker CLI
+plugin is installed. This is often available in your distribution via the
+'docker-buildx' or 'docker-buildx-plugin' package.
 
 You will need a multi-platform container, otherwise this error is shown::
 
-- 
2.43.0

