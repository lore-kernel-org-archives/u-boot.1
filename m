Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5E6606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 20:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Vvm1FONq;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=JAmDmYUh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2A17D6086A;
	Wed, 30 Dec 2026 20:47:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gSspcXhGPB2A; Wed, 30 Dec 2026 20:46:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 19E626078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798663610;
	b=MYQPEX5WJP6bx5ibDUhL0PjI2zwnIGTZfw3FeRLx2YZusk3+9J1rOOar3AE5UlbLlmjn
	 s/Oqy0jDrMdI3i89PAQb6XRQQQklwJoxtUnS0bHeupc0Gpr8XL8OUbvFkM0GL/e+C6RoM
	 0DwpUss8plYPB9ms3GWXTEIGBwEwWukLR4KyxeUyZ79hUrSrOrLOhmKCuQUbMBWM9iRQI
	 wSTXxTxm6Jr0BZ5WjlZtOTv+Bkmfagj6RtIt8s1UQ51YBnVJ4/uVR0HmEr1TgVwkjzUTJ
	 4CAeIJLlbeTlW/jOeQso2rDQ2KWRElDaDk7+cEO9LDdB1w2NHUUZ551wAynQx0nIKVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798663610;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=74i6VfveJpg/qHCwciStHJpU0RuCupY+cVFUQ1ubLQo=;
	b=BNAtC48CSlTIvuWm5uyfVGBvY6/M4QKIvXl3xed6BtInbAnk4N2mnaKmovm2khruPVCJ
	 52wdohqzn1BknMK1ppqjDx1jelVeUi+7kse4BPSqZlci213gUgOseki5y8j7umJ+Zn3IX
	 fb9jEtzXGrilq77W2BVmgoDuVSuNb6sPGFWFrvtO0vr44y+27mo97TnfriuN41wa3hXBV
	 VZu2qTF1sMvu2AhwR88AdxGDrOMKp+AQ53ZctAUYc+uk3kCoo4kDDJXxRg0XcZawFRfiB
	 Pg7fP/4FmJ8eutTJOkxuBbVQV8wgrZw8VuywxK5p4IdDikjNfj1PxJG7kCVZt/LaVHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798663610;
	bh=74i6VfveJpg/qHCwciStHJpU0RuCupY+cVFUQ1ubLQo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vvm1FONqJDxzZ3FGANRqJrziwEcNahBbRXLvHjE77ed6qihExTRTUV9nkkTNfu2sS
	 vvm2vwkwDIRkXTIXzh0m+jJ+CPbaZ7K5FiqOBUYDhRNMdbIERMQApp9N/lNHcIb+d7
	 NO3rs0+MJO6LIOlqVWFr/H2q+mNRTRSy5SCD1gM/mIrtFFotUrE5MGPgl2kAvxakN2
	 riuBKwlHBEKPlO98UTFBsTklZAY+zI1huU3Z+BNyIf8x7dPX4at1rxxG/s/L9j9Mf4
	 pt69ZuQ7ZHxilOnNc6XBKZOJOuL1ZGS8T1Eb3SLGKZNcyASOAywNz8WR4ULMzMxhjk
	 a/p0Z7JaMiejA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 19E626078F;
	Wed, 30 Dec 2026 20:46:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E6871A6
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 343B68071B
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jJPrzFB4lgoU for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 20:46:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8390D80710
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=JAmDmYUh
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8390D80710
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 20:46:41 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-866c37181a4so1770281a34.2
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 12:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798663600; x=1799268400;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=74i6VfveJpg/qHCwciStHJpU0RuCupY+cVFUQ1ubLQo=;
 b=JAmDmYUh+oFaUjdROPz4vsOQt3oMR+YLm1rgy06428lcIYmKCbJ8MkfZueH8CWb2AM
 RnSeGiQeqEDLCHhOHTHv8glJzzazCn/Fw3ue54IJQTzWuP+MsMQU2WDm6CHUiS8VBjaI
 nKRVquSz6kx8Cfqp5HAQb1eA1m/498CUHiSbA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798663600; x=1799268400;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=74i6VfveJpg/qHCwciStHJpU0RuCupY+cVFUQ1ubLQo=;
 b=zOj3NRmpUoFs62P5o4MaSJxbLVvy5AaNskqkBGOjwhOkDbXNgri5RS1r4ifuiOwway
 QCSgobYoxatFuFFv7ULR+scN2hLAjlYfi8O/5SbZoBKq1OlqTn7dn8NG8CaI0SXvVcFz
 QCQ9wmY9dFoLjEs6Qk+tpBkIzIFLqPs9FejaBJXfGtXFNG8sMF8noe5CQCMhl+V7ngUG
 K1b9CEIaJ0yP4iYZvNduj7jyqKASfiEcOt786/GQvOb1VGkYuZ9h2oRwXmhcfdf3l7No
 gvTQOuMksuso5IS/iLinlARhn8/64miyKHzZ28uzJKdGxSkztozecV5axHDtoEHrPGIS
 8k2g==
X-Gm-Message-State: AB4q+uGThnBdt+Oy3yHGC72S57urFoQGCL/uGp4981s5vFwsyuo6WxWF
 gRsBDhRhlLZICeqPFTwVNY9uh9vRi06HJfQpBLG6iXna2KSgg3FifyboDZJqYxLM5lA=
X-Gm-Gg: AZFdTZcFTVcqXN8E6lmMyEczNukkYnxo0Q3GtHtU0jI8+liVwoGGoA51iL6xU8WdwvQ
 ermGpcoMEUAEuF80D7rUfKWnfjEcB10OzVj0qg4y1s0G00fdKZZSDxnfhATDqKYS0jVYgRbSH35
 mIYaCkxQ419ScYXdeO0MI/ZwIdkIrc4TD1F1/l+zJbEF/CxBhE+pOY4JDbocBKuAYmLbzi8DZL1
 eo5i/SYGCkBJZjq+wDpIfGYc1ygyRojkbouaMDU73Ij2uOoyhP5OjYQZ7P+tgyv/krxR0jAwiGm
 DdbM5j1TjwDS+dcHQmolQNGNgejNKUlZ8HSNLov8qbLQSwp0m9nUmFpu39g2F2zAwO3T6wC7db2
 L7BF5LlSTXP+FozIEOP+ZUxZ58Q9Jys1U3V/lOtyD12u68sy1Wd39qmNThDfYhPFt2OwROGpz1V
 UvJmjaezFcRCZD/cmH+pCuVlAT0+j3XrC5JtRuPNmclVL7u4I8QRldcpMfiWC8Zrg0iSfyFMEu9
 LipzNsDcSP4vZOBghoykjyBaG/G8vFB1nt7oYbO68T4CAe4QL+OpuQbZovGcurEBOJzvrcNhBi3
 lH7fX3ZwnexhP1oP6JBimWwL+nbkDfWK8ZVcUFmJQ4XaIjjFt+lhcpei+/ES5G16oA0X357YYRP
 b9r+Wwelt2SzLwtQc9teG2GMwRxH38N/W/I2B2kyNYnETuuIhq9S8NO568Nsz+Drn3HEwR2G9Du
 FaHJEcaiP9Gv+0rzKm7ZA8DfilTb/35JZ/teNmhmRnwaymm+/zqc8=
X-Received: by 2002:a05:6830:b15:b0:868:722f:8086 with SMTP id
 46e09a7af769-868722f846dmr6155412a34.31.1798663600484; 
 Wed, 30 Dec 2026 12:46:40 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86853f0e304sm10034983a34.13.2026.12.30.12.46.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 12:46:40 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 =?utf-8?q?Jakub_Znamen=C3=A1=C4=8Dek?= <znamenacekjakub@gmail.com>
Cc: venkyada@qti.qualcomm.com, ilias.apalodimas@linaro.org
In-Reply-To: <179766991709.31481.15029772317432907323@gmail.com>
References: <179766991709.31481.15029772317432907323@gmail.com>
Subject: Re: [PATCH] arm64: gic: follow the GIC-600 redistributor power-up
 sequence
Message-Id: <179866359967.141134.5673827518531908838.b4-ty@konsulko.com>
Date: Wed, 30 Dec 2026 14:46:39 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.14.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 09:45:17 +0100, Jakub Znamenáček wrote:

> gic_init_secure_percpu() requests redistributor power-up and then polls
> bit 1 of GICR_PWRR. Bit 1 is RDAG, a write-only bit that selects whether
> a request applies to the whole redistributor group. Its read value says
> nothing about the power state. The power-down status is RDPD, bit 0.
> 
> Polling RDPD alone is not enough either. The GIC ignores an RDPD write
> made while the group is in transition (RDGPD != RDGPO) if the new value
> does not match RDGPD. A power-up request issued while the group is
> powering down is therefore dropped, and a loop that writes once and
> then polls can wait forever.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] arm64: gic: follow the GIC-600 redistributor power-up sequence
      commit: cbc47ab79abe0ae08e19b32f02e17ad92cc9fffb
-- 
Tom


