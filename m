Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A803C606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 06:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=07ogK+A6;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=XVbakD3c
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 77FB6606EF;
	Mon, 14 Dec 2026 06:24:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_qHU6eny1_f; Mon, 14 Dec 2026 06:24:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B129D6070E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797229480;
	b=oetj9+XorP6Zo8ZUUquYXOXR/szR320fWaDxwDr/00AKS6RGDjWYJobpXbTsqyHnELoT
	 rUl0ZCsgrhjHj8fEbgnUpMULwqQ0ogzxzKhNhLAsynP+mv3kBseP4JYFZBgUeU3y7HU5u
	 JmJ+0vnXAC/Tmfyd4FEwQT12UecFarqR59ZK6WbA1PGjSnyIRKWaaIskvrBquz7hMRhcF
	 HXmyQ2RrmPZI83MMFdV+SS2/euWQ2Es7z+B5cf1Bn1M0XRm4x36gEicLkPeJrBpoY+Yzg
	 3tK8zSHN4x8uWOxVNhLC4vmPkFR9+zcmYTg9wfWliD0f1hr4zAJDbgCYkUS+BwMYq6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797229480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=G5rf9zArsOJqIT/ndREIXfgFTeRXi6JwbcoMv/6shTI=;
	b=JomfqndZ4+YXsbvQHiw/en5J2tTpX3pLtihQehFy+hyPEVdHckp0tdK/MK1+7lWyUFEC
	 CVeQcIGHs8K9LC27d3XJtomMw9KXoyUYvmAbsbZiEA79ZI5xdBFPs676NKgl7TyiPc9v8
	 PJHlvXjxHy82Q6JWCT0aT4BcshUughGLBA4o/EuKRNIrpSi67Z7yJNMFhSP5Q2QTL6ZgK
	 e4pBUoxBnk3Y45+0P5H6sOGqUUYK4vNIIc3l/QIcwyFjPaW04Y9lXUqCa3MJ7DWMvLLEA
	 BjdpL3jqL172vSMn5iuHC5cXfg/2QyeQjvxD0VXdWq0QpjnutPfbmeuFxhPXszNL3RA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797229480;
	bh=G5rf9zArsOJqIT/ndREIXfgFTeRXi6JwbcoMv/6shTI=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=07ogK+A6y3aRVLjKWE3KEoqFgHXCJZ6xDmgwaSAl0bXPhjaI6U4Nq2ZddvnUf8f8g
	 mkYWOHBRN/xezyq+5hA5y6oYvTB0NvraN+YvS+FfTTwK/RSGnNARFc+GkX92FEpGSB
	 Kx3rsxgcbbczvNtrV65wKMAxTX4ZwfeFIcq4N8OQM1wRfy3zCAK+PYxT7dTZUvUHnv
	 gK1z/OlHhZkTMcxUkbH62z5z4HwiMiBjcud7msbxQLbOfqAmhXM2ybZNkWb7vIxLzp
	 3Z77q3DHY6Q+7d3fNzMx7qFnaqijj7hhCyZLRBnS4Zucdu6vaZMxXfQax5ogcfLNLY
	 ICclBHoGgl+vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B129D6070E;
	Mon, 14 Dec 2026 06:24:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D4C95105
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D153840B8F
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KUseUhYbLlMU for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 06:24:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 29D2B40AAB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132e; helo=mail-dy1-x132e.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=XVbakD3c
Received: from mail-dy1-x132e.google.com (mail-dy1-x132e.google.com
 [IPv6:2607:f8b0:4864:20::132e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 29D2B40AAB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 06:24:38 +0000 (UTC)
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-389abda70cbso3883472eec.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 22:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797229478; x=1797834278;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=G5rf9zArsOJqIT/ndREIXfgFTeRXi6JwbcoMv/6shTI=;
 b=XVbakD3cGjzkuK2nZuaPSnoHI43/Ze9GhreMVSEOY5z/3ujrSzPDTpeJTN0RTnxe/n
 PXSZkiIt/LoeHYfOP/ybm2H0aRUD3AUmWwy4DdVO4Xn4pqjz6NT0rjbMVOFrlCsP8gOO
 kZmbbhD0nYVHEXcuWXubX0fALs2Z6qc3KxkgF7dGzG0AcTRMdtHdW4YQ2gYS0Zg4mF9I
 ABODRPPyCk0ZuDQ5fVy1+3qiTBmBOEzRJ0HEx47rp3+NW6oZz9kfprn5rJ2EWSJ36q+A
 F8dT43IQ8voA7zDWD3M3FRDyRU60oEpjbHEaCdSp/1jUkQ0+Q9OX+U0+kGZbEHxnB4MA
 d3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229478; x=1797834278;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=G5rf9zArsOJqIT/ndREIXfgFTeRXi6JwbcoMv/6shTI=;
 b=dj6+PhXDlDZ/E4/ExVouvii0gOXa2k4HM0RhzQFUmQy2kobej6Q+D6ME2JTkk4duIU
 Qho7RTrI2xhjbpC0YW1Yq0COMFhne8ae/R5YTl9E3bZ4XDy76e1kegrf4hsgWu2Ya3Qc
 kdRzDn1IWSn4K9c+Z64LQRMxIPqOy37Ax+XdBL9GvkUSqTdxzXfmqHMpBYKpNMI5N9mC
 RKdf1tIJBg+Tfn0Iba9Ll3VxJHaXcKv2V+f8zuPrWw6z8en9MnP2Qc0ZyoiuTW7MHBFZ
 Rhp3mMvdflBKXDdle9hXewK5CegAf9gJtFQFp2szW25gd8P4ljWoVc5c7Td+DVX9Muc+
 ltfg==
X-Gm-Message-State: AB4q+uFKKQjBd+19EiN9de55X1cak8yqHaKyNQI4H1MkDkMA6FsqUv7T
 QamV1II/14HG7a/De86RMav5+Bm9tqG+QtnoZIjhfJIqS7x8h3kjFL244S/WDlmMxHSVmL9En0m
 xf1Bv40g=
X-Gm-Gg: AZFdTZeY9jKU9JdBKvwjsMtJa6UkqETp1RWJhNmGvKFxzMDTeB9kw98/jwKlBXAOL28
 v/TTr/LncaGIca0nNTCNLni93IDyi04Jj/eVDx+72GiUKvlMJPGKSTyyn0LnJOL92G1qrlMdpJe
 WAK7Q5j5sXmqzS1C8lupIfzAxsy5lUvuG4P+4PC23WS6MCQH430AGGwdxhx5LvIemIuoqa9hAG3
 V6Rh32Qrcl80LDo7loKJTnug3dkaeeBFvEgzWE3Xa3g+WgtbNe/6pWOYZ89kQWMVnFpdFQ6PzK1
 r8ROszCt2qWA+fNwSOPDejrnfM2xb9CwINvrPyL8XhKO4HFPFO1yGfL31npkxwZX4EgEEIX0o3V
 j5lFSGagdewksGBhmbZ84oD0dSjkyd+t6dV+wNp/jkdm13gL3ct3HxXgFwpew8QCW9yNU3LveOu
 p31JjBNDs/i5MvGTToovUlWDv174fNEiWlkhMUa/2IhTGudt156HI5/yNwb955u5qyKrwT+Z3Xt
 0xqf7qIS4Y36yaLrDwgqtvuP4f2KCplG2qwFVT5avn5lfrb++R8rHaS8oFjU9dQxfBLHtC97/Mc
 t4rj8fTajK8TDbWA0fd6NnaXOV8xivY0OFvDihVCmA9i3sOEDb3NfGUeMliBUowDq/UML43XBQZ
 xOBdKkELYFg==
X-Received: by 2002:a05:7300:cc12:b0:368:7c2d:a612 with SMTP id
 5a478bee46e88-389f636ff61mr7262324eec.10.1797229477612; 
 Sun, 13 Dec 2026 22:24:37 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:59a7:2a59:715a:3b52])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7714a03sm26680154eec.25.2026.12.13.22.24.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:24:37 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Subject: [PATCH next 0/4] net: lwip: wget: track failure errno and add timeouts
Date: Sun, 13 Dec 2026 22:24:35 -0800
Message-Id: <20261213-lwip-wget-timeouts-v1-0-d2703271de50@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKOLH2sC/x3MOwqAMBBF0a3I1A6YRFK4FbEQ89QBjZLED4h7N
 1ie4t6HIoIgUlM8FHBKlM1nqLKgYe79BBaXTbrSVmlleLlk52tC4iQrtiNFdtbWGqa3tXGUwz1
 glPuftuRxJ+re9wM0ZGj5agAAAA==
X-Change-ID: 20261213-lwip-wget-timeouts-d6642e3a643d
To: u-boot@lists.u-boot-project.org
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Tom Rini <trini@konsulko.com>, Igor Velkov <iav@iav.lv>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.14.3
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

This series cleans up lwIP wget error propagation on next and adds two
optional timeout environment variables for unattended netboot:

- Track transfer failures inside struct wget_ctx with standard negative
  errnos instead of relying on global errno across uthread yields.
- Add wget_timeout (ms) to abort stalled attempts earlier than lwIP's
  15 s internal poll timeout, with command and environment docs.
- Let a client give its lwIP context a time limit, so the waits for a
  name server, a DNS answer, and an IPv6 address or route end with it
  instead of running on their own timers.
- Add wget_overall_timeout (ms) to bound the total request time,
  including those waits, and retry transient failures with a 1 s
  backoff. Retries are skipped for streaming writes (-o), Ctrl-C,
  replies whose status is not 200, 408, 429 or 5xx, env failures, and
  permanent errors, with docs.

Each patch adds a sandbox test to test/dm/lwip_ipv6.c.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
William A. Kennington III (4):
      net: lwip: wget: track failure errno in wget_ctx
      net: lwip: wget: add optional wget_timeout
      net: lwip: let a client bound the waits made for it
      net: lwip: wget: add wget_overall_timeout retry

 doc/usage/cmd/wget.rst    |  24 +++++
 doc/usage/environment.rst |  16 +++
 include/net-lwip.h        |  18 ++++
 net/lwip/dns.c            |   4 +-
 net/lwip/net-lwip.c       |   9 +-
 net/lwip/wget.c           | 200 +++++++++++++++++++++++++++++++-----
 test/dm/lwip_ipv6.c       | 256 ++++++++++++++++++++++++++++++++++++++++++++--
 7 files changed, 488 insertions(+), 39 deletions(-)
---
base-commit: e6b2e81e44a2945881c2f7982f9fdc49c4b796e0
change-id: 20261213-lwip-wget-timeouts-d6642e3a643d

Thanks,
-- 
William A. Kennington III <william@wkennington.com>

