Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4447606A68E
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Qu1+ua8k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRnAh8+P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A027340A16;
	Thu, 10 Dec 2026 18:13:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9TxhBoCejqHG; Thu, 10 Dec 2026 18:13:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DFAB840CAD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926428;
	b=RDER7qC+TdU2r/hsGNJ0NYPmi3xi01ZyzSJ1ARaG9FjGpOp9jYp7t73+UM6dQwNIZzJ2
	 FZUoFNLgmy2F+6keaaOIBebDraWOJuhMTqdUHkUBbEizI2qamO09nESgJpIsiQa7I+Euh
	 u2n/wP3aaVgdWN7CmRwyTWY9y1Y0Irr64w6jNVAbm5J9q2ijxYIxJ+yYk2bvOs+gW18Ci
	 6gTpwRUTUMo1yCv3g35zzJIoEUi3EJKj3Nq7RO3hNs4TVG0ggFs/5wjOZGiv5yEgIpnkN
	 4eodXVroqqsCV77qJjJO1iwLImFoFfpVtOz5WsM0grcsCoxDkjoBgjgoUQivMzofa4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5WlXGjX3j3tjX6SOCOdULXgdMSvMG9dCcqL4sOrL02U=;
	b=Ew+vQyskstsaQbY3zt5iDgDrGiDtlcKx36oCEaeN4f+KEgKXa8+I3TmBDAgF/BPUJp4r
	 khDRiiPXPc5qiygTCzWUwJyLAFJdtE3pLkTSFiUB3Pih34L/dMPv89ST8uGNkrWwsZ1u6
	 47JCxnICFFiV8pxiFzmdU83vDCiengFCuD6L4py9p6/VgfoTMMUrbZV+1fjgFodOGJLxe
	 Q/o4XgS+h7RU+woAJeCKcabAOKq12lBf9Z+22MxVa4Fohjj+EcNlzBIHW3U++UTCh1bMO
	 dlGRYVgqJYB4ZlC8qrKFlL9kFoHxuhzdTojk02cm/gssQ6COVPpbI0vtq9cMGjJCIDA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TRnAh8+P;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926428;
	bh=5WlXGjX3j3tjX6SOCOdULXgdMSvMG9dCcqL4sOrL02U=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Qu1+ua8k4zmeP+at/YpphAzJP4P2vQpInUG21WLrcR2dJ+4xxvE6LyqybJ4cBhZpL
	 xWYOxXFi+nzVzt7xXWdxIGiWgJwEbNqn7AH1nvPzHYG3sVC48cwPCKa+dBDbOtDz+v
	 vImJwuzplAMMHfbne/lqSHoMOJlHANhE46OLlxC3ZZeoCFEC9MnyRh0chu9bhmmRPT
	 z87y8VXlJquQIubQLPeAFMDBZqlonGNz8IyeMj0O6cOqsOS42Gjtx5KKFvjhJcRuSX
	 GLTelgzGA2k2pR9/rjTV0maMxi+Ur7PFa7FLE8JogA0Kl1uuFCOtjUCasbdIlFewen
	 zAtyp5+wBAJdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFAB840CAD;
	Thu, 10 Dec 2026 18:13:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ABE2176E
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9D10940A16
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JV3JggGnu-JH for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 18:13:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 05F4240CAD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42c; helo=mail-pf1-x42c.google.com;
 envelope-from=visitorckw@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=TRnAh8+P
Received: from mail-pf1-x42c.google.com (mail-pf1-x42c.google.com
 [IPv6:2607:f8b0:4864:20::42c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 05F4240CAD
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:45 +0000 (UTC)
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8e62bd929acso457209b3a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796926425; x=1797531225;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5WlXGjX3j3tjX6SOCOdULXgdMSvMG9dCcqL4sOrL02U=;
 b=TRnAh8+PEl1wEoX3GKsAKcgEQxfiPS6AnEMXRNIXE4o03jUmgXHk2cCN5u4ld5JEv3
 aFAnzthcJP5HjFRg9dAZL4mTXGMXC10cy2kaxsJJaQYLQ0991ruxKunLAHXbix3Z4+sg
 sugUlVc6evf5OKOm0w5yxaepBe+eRzGyawhcw5eXKjWcxlLeKZ7dbK4okLhgPVMlltci
 QuxCDiYP0a8MhmU9XaMWQEijR1GdmRDYQWSTB3G0/cOrle8dUYvqxazjNxWr2B9OT6za
 xg23RQIpASnaGQu8o0zFIwopQ6M4jy58BXo6lwn9otYx6ZrhxCjLd5SG3MK85pO0pWzV
 zt2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796926425; x=1797531225;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5WlXGjX3j3tjX6SOCOdULXgdMSvMG9dCcqL4sOrL02U=;
 b=0HzkckqG3dAE8Zm6m97P934nAJWUZe8mgWT8P5aoYqmJhTeVtA37RPXTeezmd2X8bk
 D57B+RZRBj23VOtWOjl0pMvteF/AlyFZpyPmxDr4XGKysANnVSQtRJv2m0sRPmA9cavX
 tFl4DC8wptX4/fM8V84P9fmMMmH+yDofxfAVsof2HDvRLOZsUJ43v5aFVgnDiqfAfSio
 4BX/okAIOwlsx/V3PN4Xd7MbcUmUUQJ+WaOqigEe+zunqeQNR3GhOlVRkEVsbPB4jaUB
 MLbZA3NxPFc0A6DIIGwmjdnfvXzfXZih9Zj3EfNTkFZ44MKysW8CJcORnw+VvqnirnEQ
 IYmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHjgzld9+xLsQPHD/XpaPqviAHo1JLO0gcV3DJLz3c5SyWL4yBiA0CUxV9Xx1+y3oOlflognY4=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHe3FLHVHUTARpPeDWfBM/u/0huvBOyKgR7Z9cZFuZugRxKZvEB
 x0wrmz3OZLbxn0o7dns8O5LjXsEP+jPUH5Gy5ZWa9+qUSFgA+h1oJEHp
X-Gm-Gg: AZFdTZeAyb03FSgd459CxrrzqaA0qf9MIyZKXLa5riy6VPCyTvtBWg4TrI6MRtUrI8Y
 FJhKsW5Z2lFobSh08Ha+mtklSfS0TMCnMjmiC7/7kt6qqE9WO74Ea3wYms1L+1qSu3MSrDMMHhN
 zkjoeweNuvhOWRb0FO9lE7w92bqk/r8zUsKz7mEHMhjefHQXLkAdWhTj4cFzlx9EzH1f4JLDx7M
 TPGBhvbY81g/lFa3DwHuPoka0DoelyvOcdtd/TB4gnlPn9faecEGh2eLpEcjy2zHSVVKZACKtJf
 FnRKdmpuxwmDhqRYplwEeTaP+NGqqVJS2igw5xgM7LbSZnS0kb689OyWgWFc2KBTOCunypBReu5
 gv+BttTX+khYMbVPAdLjZ/fISuc2O0Jw1rGFuAqbUNr/BnpOkzlahafWauSwxlqJsafSZ/zm6uv
 iBlZ/Xz4PsARtEZci8tcMeFVtD76KOIbSHsOEaDiEVkJw4+Aui7Eq3RYZpyHGiA0HwJ0TOyhMVg
 ULgXu5id0CuvyS2M5zO1UbDzdysys2IhseAZO+ghdcHzXOwHFOJu2hciH6gS2f6ynpcJgSv8B/u
 9qj4z9Rg6Ao/T1bK/4gz5IBksg1i5x+VgWj2PneZ1qWX4pVt2p0X/s7f8tqUFq6Wl9ZR7niQllH
 t+70r30K59bIm7MlbKFHmvA4=
X-Received: by 2002:a05:6a00:94e3:b0:8e1:8f12:3129 with SMTP id
 d2e1a72fcca58-8e7c69f5c5bmr384222b3a.10.1796926424382; 
 Thu, 10 Dec 2026 10:13:44 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fcb54a48sm4363619b3a.53.2026.12.10.10.13.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:13:43 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: trini@konsulko.com, bmeng.cn@gmail.com, sjg@chromium.org,
 tuomas.tynkkynen@iki.fi
Cc: marscheng@google.com, jserv@ccns.ncku.edu.tw, eleanor15x@gmail.com,
 u-boot@lists.u-boot-project.org, Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: [PATCH 0/5] virtio: Add console, input, and pmem drivers
Date: Thu, 10 Dec 2026 18:13:27 +0000
Message-ID: <20261210181332.2899671-1-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add virtio-console, virtio-input, and virtio-pmem drivers and enables
them in the qemu x86-64 and arm64 defconfigs.

The three drivers are independent of each other, but are sent together
in one series to avoid conflicts in the shared virtio files.

On qemu x86_64 q35, virtio-pmem backing memory is placed above 4GB, so
patch 3 extends the 64 bit identity page table built by x86 SPL in
build_pagetable() from 4GB to 8GB before adding the virtio-pmem driver.

Tested on qemu x86_64 for virtio-pmem, virtio-console, and virtio-input,
and on qemu arm64 for virtio-console and virtio-input.

Kuan-Wei Chiu (5):
  virtio: console: Add virtio-console driver
  virtio: input: Add virtio-input driver
  x86: cpu: Extend identity mapping to 8GiB in 64-bit page table
  virtio: pmem: Add virtio-pmem driver
  configs: Enable virtio-console, virtio-input, and virtio-pmem on QEMU

 MAINTAINERS                     |  15 +++
 arch/x86/cpu/i386/cpu.c         |  16 +--
 configs/qemu-x86_64_defconfig   |   3 +
 configs/qemu_arm64_defconfig    |   3 +
 drivers/virtio/Kconfig          |  24 ++++
 drivers/virtio/Makefile         |   3 +
 drivers/virtio/virtio-uclass.c  |   6 +-
 drivers/virtio/virtio_console.c | 173 +++++++++++++++++++++++++++++
 drivers/virtio/virtio_input.c   | 144 ++++++++++++++++++++++++
 drivers/virtio/virtio_pmem.c    | 187 ++++++++++++++++++++++++++++++++
 include/virtio.h                |   8 +-
 11 files changed, 573 insertions(+), 9 deletions(-)
 create mode 100644 drivers/virtio/virtio_console.c
 create mode 100644 drivers/virtio/virtio_input.c
 create mode 100644 drivers/virtio/virtio_pmem.c

-- 
2.56.1.987.g2ec0ab4260-goog

