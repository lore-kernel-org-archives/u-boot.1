Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEFC606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Kv5/Wnm1;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=CnAKwB1o
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 898F160B1A;
	Wed, 23 Dec 2026 23:31:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kkf6NjJagGeZ; Wed, 23 Dec 2026 23:31:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DB05D608F0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798068690;
	b=GbernUt+x0RfhjNDqckAZGtMUWayrfxcmuIIxYq8Dep7zXLw/PydTZg1gPyW2t6+/Tkq
	 O0wnQcBURBHLDVewhJgYwEsylygmSQQpVue6RV8lE2uaqIAhEbdhtCF2Qp7MAIEAJY3Js
	 1B3D1v6zzixPX1wcTNXSNpqcAonowSgs6JezTD2rCkOY5qAYDkeBFkpowEGRMnYXkGT66
	 +UpDgkcHxlPpuqCJa/Pv3ctFf2LVMJmxPQcCQxxJDBvcq/ZYL+cqF5Urp7yB23E6YCILO
	 s6ddaORW5Q34XskizcO6jnGpl5DXoh6qt3Mu5MPUjZxlNOqlbM+ZARGKZgZrGEYTKfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798068690;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cgwxcPW6Obl56AKQQZOy9z7hMLSFf9lIv53YFavjJSo=;
	b=frAi01SJbg7i5q/1Z1QJDxoFq7osSVO/AdSo67DyaKn86aE3v6H4OPPyQwaiLBOuxYs0
	 3yXEfOTCZ29NQzP0nmrmgypWDsY9Rwv6v6VHu/f7C/QlMQBX4p2enQg+Q3oMxfnlE7D1g
	 kXD7eNVuQOF25KnFBXTxep9FFpcA9PJYj7zJs08SKxzoorZqKIahhjpmLBa9+NdclfyZR
	 sY+MdGlQHG2IVyPoPv2olLNJFBzq6AEgfvDojxFIn4l9ievtT/0UAsYPA63qVypX8Pf92
	 gXG8GgLZo5GQZl/udk4QicN+IATH7n8qPl7WVIxdv6ugzTUrqvXKiqHP+fiBxw6/66g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798068690;
	bh=cgwxcPW6Obl56AKQQZOy9z7hMLSFf9lIv53YFavjJSo=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Kv5/Wnm139Q2OigOWFNuuHqj0ozBByOJoUOwcWnxOBBRTWV5B0e/BMTgUMTayA4VX
	 sGuFzQCXCFT4PAbyJLFkXsrKapFggZ2nKia0ge1RkiCkPEI62oPb73XflNnw+J8Cb5
	 Ziq1Hlr5DdA8sI6G17ovkERmUNGAtUY2KwVP0Xjm0OIx0UBAX4xTshVFA2mql4YR3c
	 NmcGPbxqi2EuaPGQ2zQNmVQ9RZ7CqZfNtVZeEHKwbD5eqSOUTKrdFAd3MQASMMqGi4
	 yUjb5rMOsQA5sZJZ2rGs+BoxGaI1q8P8nN4FxK1RJFe968iBO0zcvsNDJg+jmFzCZ6
	 +POQJIf6n33Dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB05D608F0;
	Wed, 23 Dec 2026 23:31:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E1E7A22D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DF46B400FF
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6bmmiDWLN0Qd for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:31:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 420134008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=CnAKwB1o
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 420134008F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:31:26 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-865e37abe77so1586736a34.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798068686; x=1798673486;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cgwxcPW6Obl56AKQQZOy9z7hMLSFf9lIv53YFavjJSo=;
 b=CnAKwB1oai461dWxTqW6ntvl+p5PjVg+sE8CjfmeIu0MCDTWNpcaHQwJFq5QNeOSeJ
 uBgZaAwG7Rqi2AYh7L2vaqDlIhychTjyzupV9Xb7Hs/bhnWp5DCdwIyKJp7MW62fZxn0
 djJ3LTg9m5XmKRFv4IKSOr7nnmk1hMXWeGrGw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798068686; x=1798673486;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cgwxcPW6Obl56AKQQZOy9z7hMLSFf9lIv53YFavjJSo=;
 b=WAlu/OiqnD7JjwNLPGTZpvMZ7XUTzF77dQSeGlMW1YOEV3nuaFMEGaLXcgU+PWDeR+
 ptXnIU0lp79LM72fR/+65a83l9T3XG0r6bPnhmaoUsvqh6GikLZDjbQV7eIW7+cgHYjn
 UdjJkxZw77C77GrPmKGRAFaq93Y8Elcd1fOl9Dpz29dRus83JzuHgqjaE4PqXO97Oqlg
 XtSJAHdtBx/OvSaOauyKw8RHiYEZQ6/Bp9RGDxQOr82n1bur8UzbXxpyCA37bAw97Mso
 nO9dCKgRu1T9hDxy2avDg44RG7iDD3h2VFWBSWwB9b0Nf41TaK2/oLGnEIAgi2yykhKY
 6xSA==
X-Gm-Message-State: AB4q+uFvDrni/651mTVuW0UKqPXGNH4TNrUm1Xd+yCgHqMhtXFG6lGjJ
 sGrL895ldAa9F9abr/eefw8rHQSS2zbj9S003XNsdK+sBlZd3RQ2nHKL0LvaTPB9LF9xW/zZAVo
 NTKrNUm/iTQ==
X-Gm-Gg: AZFdTZflKbh7lvUe81uhP9T6nRuOo14JSrq2Fus02fBtcRE+22jE58N86n28kKXO0Vc
 qk0CjZ6YVxWWlU4Tunv9dfL+TUu3eeAC86i8yN6IEn8F9KGKSfVr7MBtXcPS4TJxkbhtWGySDiY
 vufVajXS99t3ZQoukOctmOkK31k7tT6IE2Rnrx+VRRJAGcXfhjA4CbVPLU3skmp0c/Dk9Diuqqh
 E2m5sv4q4HUgp4fTW1/qFkQkGeKH+4mT2NTUkN8xNPwQrBcm0+ZGKH+fDd9wJAhOkQTBNToKgxX
 oup05IVE4hOMBIVUYy/sKUydtYV1JrUK60EZmXb61WOCintbtd1VZiMcrudK1G+Jm/mV8LMT0Hp
 VnXCtzEXFw6gIei3awGPLZjXMXByLwXuJ07L2ilLxv8Hgyufhv0XPeufkPA6r8VZHbTqqHivx+D
 9dIjkHzqUB0vT7MykOj8PXFdPWr2htfs8BC7EDEF5N/xEhzgrcdoE9aDupjAqtYxJSxZhdxL3h5
 moI3onDfCaOBYPAGyQdpJYJqNcrKuslaxHe7SGQk7FfWcF+IBdsFaNnYYX+R1vqVAUH+Q43B3og
 nCYnyi5k/w26ImlJyaB4CPewg5dbyK0gpeDUA0aGzxqojxkzRCnN4frZlP4TjXwrLa39T0nK/hy
 GiWkGGTvoHMemBtWo0CKzDCkvl4Cbe4OEciq0nEhHh7VFkTFlU7e3VzDZR68AHCLuI0KuQ0sjDQ
 S2Nf5VrkXX3U0/O4CtSv3bfrOfU4Q+wJzSguMWIWUtwOXAQgOZ3UBG2vYwD6WBoUR09gyJ3Gbcv
 +oYiio2amU23MwiepdKHdqtbA==
X-Received: by 2002:a05:6830:c:b0:866:8449:8175 with SMTP id
 46e09a7af769-8668449847amr4861854a34.27.1798068685917; 
 Wed, 23 Dec 2026 15:31:25 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664cfffe76sm16191380a34.3.2026.12.23.15.31.25
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:31:25 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 0/2] CI: Dockerfile: Start using tarballs
Date: Wed, 23 Dec 2026 17:29:23 -0600
Message-ID: <20261223233122.1634052-1-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey all,

In our CI container, some of the things we build can be easily fetched
from a tarball, rather than a git clone. Given the state of most git
forges, doing this is a more friendly option. For grub, move to 2.16 as
that's the closest to our version which also has a tarball on their
git forge. For QEMU, they host tarballs on their main website, so we can
start by re-using the same version.

-- 
Tom

