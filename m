Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9970606A338
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 15:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mAcWpO6t;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=djNmqWUh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A304D608E0;
	Wed, 23 Dec 2026 15:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fBvhTgyl3Rtf; Wed, 23 Dec 2026 15:17:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 04FE260AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798039043;
	b=AtuKy0Pn/8zQBkyi291HLAD8uVdjh/5Mei2MTgpISaXbl8sMPwl+PG2UUmii5klTD+AW
	 OVdR168hSqmhoV3PU8Uf/UQx8ZTKhuidgdm/STJRSrwtq1a5mhGSYO1rIs1kkMklbOerK
	 FD86/vKdBWZgdM3juQNJpLOy+j2wW0O6ajeK6RNKnmVtXnkJXf96nzzEcvCB9FKsbAzu0
	 7w+1Ilg+ymjac+hMgxyM5E9K2sYSAc5ccDG2vkeWcgj7tCurzZvr+o1NSTzDpaDoUv/LL
	 ACUXhpy1R3YzxLWSjT+YzpmMG5qmaYfDfIhiIcGMqxB7IOoQ9JD6it2tni8Z8Tu1jmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798039043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Yp3eB2AjVN3hUFj7oI6KECyhm4sY1O4t+tMts5eIhDQ=;
	b=gttVqDgFIXNnhzBznbmkfOWzG+9TuHK/dPX/QDNzyTRqfuOuZ/2iQUgy18KvivdY5Crh
	 eU5bJ7pe1INIgcb5kPz7JU02XhtOUgZ7D3rEJ/v5lHd+QvjissmSxisgwQOxNgiGcSgor
	 M7qR8HaU4Xahx2P9CpK2GdB0SE9e1A6Yhzjfpjs8ntYhS2dYJZkMDERdBZDBNM60ZltL0
	 ljr5opEEq3XNA+DKIyodvvcVWmrnSskCPdHpznTBuIgrRzPQsQVP3CYp9KdjdaKyGsScJ
	 BDJItXD1rj+OhvMrb9iX1w9OwaV8A9xI+cSCz2urq7qPhc4AyCCFVAEid5aWM4e69Ew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798039043;
	bh=Yp3eB2AjVN3hUFj7oI6KECyhm4sY1O4t+tMts5eIhDQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mAcWpO6tdxG2Ulsj0XcHVNcvHorGumRTDu3TBnyzyraWnq+MxqFHtpert/Ar1nbd0
	 /an1qlFWhGG+Qq3boGLcAhJ1sQL1BIghYCwjkVgqa9/3/VBhem4Wgq89ez8mqGKuFi
	 LoiqV6XKrKun63VApGfwfqkTGl8hbEUHPpK7TbxzAHNUHb9Io2Vionv1qSnHZzphCo
	 /7T3uPB8ojauqnqbQmTov1G27JS5QBLNBwZPsg7UkKFHeEFQcubBL79bpa/aDWKIac
	 /ZcDzt2jD2UoyfbO++hxyHJT/mINsBHGx15CfHmgs1p8RnpwtHY4cXt8jtEcPAmvy3
	 YyqaHYcKTwITg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04FE260AAA;
	Wed, 23 Dec 2026 15:17:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id ABFC1352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9D37C40B07
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L6lJELalHADb for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 15:17:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C1AAB40AFB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=djNmqWUh
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C1AAB40AFB
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 15:17:19 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-8654be80da9so1239377a34.2
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798039039; x=1798643839;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yp3eB2AjVN3hUFj7oI6KECyhm4sY1O4t+tMts5eIhDQ=;
 b=djNmqWUhyKMQQ0/sG3dwXGFqtJVUKU1B1KGhjKyTxwFCoMdMAH/lpzaCAFZCdIP2Xu
 qB+yGYALwxLQp94OBOn0ZQRusMvYQk8VyVfr8qcVrjMo0duX7MDO+Ox4iCHPOIaGmIG3
 Jyop+TVS7hf506VYmYiT13Cc29Gid/YLuDTUM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798039039; x=1798643839;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yp3eB2AjVN3hUFj7oI6KECyhm4sY1O4t+tMts5eIhDQ=;
 b=SfhNFwikTCG7kcfDkJ1MvLe8nDQeyw1xoURHpJlPMdNXVp8LVwvuD3LoXhtr4nQAAs
 x1OloLrbVgNj43C8OFji9/A41RJB0q3eAFc2/PsgYYATW2klzuBq2Qd3PYG4iVN5wPPa
 8pQolqFfYaFok98IpJNLFhLiAqXZWfIcfkWkqjeCJIZc7oTO7s+0RG1Z5o9BQeBNgYvN
 exruJVcsugJrkeePVdYu0QzmyO6hEF7sOyP7l0OuJGp30JKKg6y1lQmxgN391/spZOOW
 nwSd+lvIWOzXzW1Bdm+5v/E5z+LZEIWc7pIbF/kvwuXTgFmg3z7Q2tyET0aK72HMi62K
 A9wg==
X-Gm-Message-State: AB4q+uHxHKMiiRQpujc0TyocKsHcJNlIsh8vBOmwhrpXQTd8rllsijfj
 vmx+DfEqiYHlRHl8EwSosyPfdqc6TPJFe0brn7SD6wiwv2riB4b9C2ojrBRP4DOyEb8=
X-Gm-Gg: AZFdTZfrvXDIpSe/A8GxousYvWbavR5ahgSw/+lIzhXtf3+772M9qHfGhw3HLXoljuk
 hH5LwRikaOl82EZqX5P4XHCRYTHvoVekVeNaiLzbj5jpRIMQr45FcLKU5La0CHIsd4+dWdWbCR9
 80/bxIwRnrdkQ3vNF+K8AQ8aYzUHQV1yQzf2l4UV/ATFMkDGCDzfsNAKKz5s9cG1CiUd8m2y/Y/
 /Q3k8M3a2sw8kgfVR/HSSNjYBuXaAnjJ+uHJw/OSaHLad3H3g98PmAhk22GdL4YxURLi3EyLAim
 Q0e5M1y3WO1/XA5YzxNSFqzLKofAihEmQqp+rJhBby8qJcTwcug4AF+CaTVJHoX6k3m57wvppty
 Gg2+EX0oeLzNAROv+oWs9RusC8JE55czXUXbc+jlH4JB+4O7Gbo0Nhzq9t0FZ8nN17L3RWXGM9Q
 nZqtx0f6xUOaF1kg4CsAkrg2AmPcA81IjN8BzVujzeWbb657HpC6+fPN1kWU036K1XiQfdYqLPQ
 gFzX60n19+qb42szqjpGFSWkuT7zsoXcwjwid3vHA/3AJ1Bdf2aMDvCippA/C1r15Rl4Qz1A8tE
 qv9mT3yi6bpH9359O1H/ojwcAX9UiBcKIoJwTIZqUOYrkye66GxlTuyaF90xTHMD74VDQOHkmuZ
 +KaNaq+85qq5oLnYDEu0/Ou+cp1F2h7x4I4o0hQEE5bIeBPLr3wURmWd54Axz9rHXmuAr9ZqAeV
 JwHPosT1HllJ3gbSB+xzXsgqNFQOBKYTmXvepkNSb/rp5nMpGFPTQl+C8hb3P3w3JbKYEur2GXe
 A==
X-Received: by 2002:a05:6830:2e13:b0:866:5662:43d0 with SMTP id
 46e09a7af769-86683ee3b8fmr4785838a34.4.1798039038705; 
 Wed, 23 Dec 2026 07:17:18 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm14323392a34.4.2026.12.23.07.17.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 07:17:18 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: m-chawdhry@ti.com, a-nandan@ti.com, neil.armstrong@linaro.org, 
 bb@ti.com, b-padhi@ti.com, ilias.apalodimas@linaro.org, vigneshr@ti.com, 
 marek.vasut+renesas@mailbox.org, Aksh Garg <a-garg7@ti.com>
Cc: u-boot@lists.u-boot-project.org, danishanwar@ti.com, s-vadapalli@ti.com
In-Reply-To: <20261208131410.1155086-1-a-garg7@ti.com>
References: <20261208131410.1155086-1-a-garg7@ti.com>
Subject: Re: [PATCH v4 0/4] Add PCIe boot support on TI AM64X SoC
Message-Id: <179803903762.1143014.10036058197921908817.b4-ty@konsulko.com>
Date: Wed, 23 Dec 2026 09:17:17 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 18:44:06 +0530, Aksh Garg wrote:

> This patch series adds support for booting over PCIe on TI AM64X SoC.
> 
> AM64X contains single instance of PCIe controller, which can operate in
> endpoint mode to support PCIe boot. This series:
> 
> - Adds PCIe as a valid boot media for AM64X.
> - Enables necessary config options to support PCIe boot.
> - Adds the documentation for PCIe boot for AM64x-EVM.
> 
> [...]

Applied to u-boot/next, thanks!

[1/4] arm: mach-k3: am64x: Add PCIe device as a boot media
      commit: 759eafe8bbe33d4a7224fb99cdea2bd441d3afac
[2/4] configs: am64x_evm_r5_defconfig: Enable configs for PCIe boot
      commit: 966f04b5fb1e3645c78b1deacb6a7517fee98711
[3/4] configs: am64x_evm_a53_defconfig: Enable configs for PCIe boot
      commit: 56847ec6790e57658148c492fc652eb9b91d14dc
[4/4] docs: board: ti: Add PCIe boot documentation for AM64x EVM
      commit: c49ed05872f33afdf213778697a8cc8eeef3bcec
-- 
Tom


