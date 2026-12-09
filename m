Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D283D606A325
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 20:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZJDfkdnK;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+lgBnJU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A501840C61;
	Wed,  9 Dec 2026 20:23:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F8aP07N5RDs0; Wed,  9 Dec 2026 20:23:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3E96540BF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796847807;
	b=g0i5pi9GFfX2+y43ku/GC4ZCr2r7bw4GFg/YIgQ7cqUQQ6PAp1/9ZjfSu6tQKLQt4iFZ
	 ikLrVzVUDeehs95cbJGphjaQ+KAkAEkTfE/pM+WCwM+AFOaLrxlP+r8TCgCb7tTyft910
	 VyYtQprWeNbTdwU+ZE0GvB0YWVq4yibROOmp+p4PamQ39/1Vn5euh9Yfxjbnda640Tp/Y
	 fOyImnvPZVkNN4UfQv+K+fU9vfOpLxSEDf5YEsKWVS5nr26scYNTa1BlbR5iFMwiTeee6
	 lIQWEgRePtkCCScbOw6Jf3WGkIxI3SFJLrkp/mN/48yDaVtlsN9zYN/a6YXe5sPMLjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zlwP6HdNwvT135PyYCpmQVcR2LmUJdYUYig7KvIhjjk=;
	b=kMOc/p8NUB1PleQ5btELmtrYPZMOomP07bfzB8KXW4OuJbmFFe0GbHeEfQg0dzv6Bjab
	 mG3D9iFD1QNTR8hZQh0W6hC5HhjcuHayyUSdHOOTYOUUbDRirb1fsZr7G3dQq42sy8xvI
	 jdJV1F5wXp/P9k/rqmuRmrDsS85WDk6/jMWG0ydUIsfrlNmSSulSPMYrfRocEYwfniRF9
	 rrkPD0dZacMmwjmOPuv3UzibsjtIIuh3471SFr6nS/LchOzKXR+jv3mXKboyp5GllOleF
	 vCvdAin54dGKLKKppL6Y0SShd8YKDikYIXLFFbimy+rbvcvdZnYtr83Vm5U2EXda8gw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796847807;
	bh=zlwP6HdNwvT135PyYCpmQVcR2LmUJdYUYig7KvIhjjk=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ZJDfkdnKdwa1wOi3hT47SfW8lst6PF4VL6iiq2yUfBqwGsPr4HVZlvsd2HBTHnscA
	 2+w9TYZ0HjvNuqb5VLRXu7qsqo/MA3EUBSd1jbmF/+JnfW+5bRDFGc65O+vALDG533
	 lnROpgFuA+aIGedU82+o69ukN1ouJsr0iWjRndhaMnoA15mXu/DhjDXSjJb/R9Jqep
	 FiLCFHvyO52X6fK01AD+1C2ByqZCQ7gAbDbjt4tRnaUWLNJ0XGmiB9Zrney7NKhdbY
	 OQFKif0mid19C4HfVREbGTD5eo2iTrPR8t0AmNPjLLQXqOYZNe+4y+gycj4qd/mN5z
	 AnCEJvynzNHJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E96540BF9;
	Wed,  9 Dec 2026 20:23:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 26DC02FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 24B0860DB8
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3hcU8Ap1MmsF for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 20:23:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F92C60ACD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=u+lgBnJU
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4F92C60ACD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 20:23:23 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso13583335e9.0
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 12:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847802; x=1797452602;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zlwP6HdNwvT135PyYCpmQVcR2LmUJdYUYig7KvIhjjk=;
 b=u+lgBnJUQagMeklwNnGbxk+Z1Kj1EzZAmbkvsQf1qcKAl1QEudBE/A/abgqLQKzEIH
 GKvMw2HrdvMJfv/wGSGwFIvcGYm6A3bKnTt53+qE9AQCz7V6ig2K7i5S3F++4X9d8ybR
 VqWKw41hz1ldApDkxOssrr24rW0SYX5KghpPFrW15sHHAt+CAobhSjJs6mZ7DIXWnB0k
 +39DW89lklrTsQPzHWCs4OEJWXpvpMp1ETUgBOcJcIM493HZPzMfCCEywIXe8xHlWDB7
 xqB7799uygEwejGlYWbt13Ug1dr3X4p2298Wov9B+6FztdYVl0e8r9wVgUYXY0FmZQUW
 qSSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847802; x=1797452602;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=zlwP6HdNwvT135PyYCpmQVcR2LmUJdYUYig7KvIhjjk=;
 b=0FbrpDHoj1Xpdq16lBQYO6g4ZZeCkfrJp6E/O/BZ1gg+pidnJ8QxNYwGeAk12RuXno
 l4ILtRh+o3MSjHbeV2a71oLpfSFdQlgEQl5X37Y3W/zcgga+UhmTC6xndYGZXxrXDlLn
 wJsjJAo+vhCey4y0lyL7jbxdVBj0UTsQ/ll71iReEwcggO9IWvLPMEvI/buVbakySDUD
 XknHh5anJWjCbw/nVuDDqOVlNP0HYXH+qxD0bXArGeYEknK1zyHOeu6wj3fB755kcgmg
 dYew5qFmm13K/O+AwU1DMrbHPQIobGURe5OR+CaRkivOX8N3FOkBaAcL454qRF+DHVOr
 zJaA==
X-Forwarded-Encrypted: i=1;
 AL+hErH+Or2gioMUi8K/hY8FFm+WiRw/2iYIE8AZAik07zA1wtVeI8L60oG90p+7QLXgblLdeVAuSlM=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/vAKqRSdXJRaGXb33KvPwhxW3xio/RfjgQNJI6RBDWcow6Bp19
 /AkgXZyaTDMbCGLTo3S2T1ptRyIgLxIHyJnqvUwu0C4KmEdq71huvyxht8S0OL95JMo=
X-Gm-Gg: AZFdTZdqZjG0QwWB0cZBorN7en9iu03jo6Bb1zBxAyaxDWL1TU1rMlL0hNr3i3fIa/F
 x+/VVB1om8RsGkJcDE8W5VVHOKk1zffFYVWzSeQrqhNkM7M3ZjnOH4JvV/fz20Ixv1dEppCnIOT
 LiCVzBaWzLDsi5zHuic/OfcXmxfFd5kgb+t0lPWS9HmxJw9zvHxJM2Lu1RPs2I4VSahTiZmnyKl
 wTDVHsCv4Q5S4jmaRI27ICeDWKcjU4FxTuAH9Ch287M/4mOLym1dm1k8lw8WO8rzNmLIfvO828I
 OuIlvLE9kptgX3Qwg5mWYUsrFvjt9giUHiK6f+pG268fBDqZHtvThuXwOEh++Y4xF8lv8GrVYbY
 5fGHj2INKZdscoWpq6JrH95YHFaVRLPHjYgjXMBZCPADTU6ODtl8d7twzFAoy2JMrCQ2Ur7uulB
 2QlXX2H6jF7fIi/M3U5+II2p5IDRIX5fgLlfq0WxFWNvXis6LUKx7RH1rmFVuL1DXwGwMF+LT8I
 9f3w4vmfPsycxpuMLYe25JiV+jSWJxY6bZwSlfqlp/H0tBQKyithhCzHcwLFx9rzW1Obtjsjk0N
 tRxJ5wW4iZReuwOFpxjAZbPdpF6cyHza+jyRn0md/G0lZy2Dph38fVlPhA==
X-Received: by 2002:a05:600c:138d:b0:4a1:777b:8a12 with SMTP id
 5b1f17b1804b1-4bc0ed34bf1mr76265835e9.14.1796847801759; 
 Wed, 09 Dec 2026 12:23:21 -0800 (PST)
Received: from toyger.tail248178.ts.net
 ([2a0a:ef40:13a6:7601:aa3e:e0e0:c114:a058])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029007665sm8913786f8f.38.2026.12.09.12.23.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:23:21 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
Subject: [PATCH v3 00/11] clk: prepare for adding Linux CCF port
Date: Wed, 09 Dec 2026 20:23:08 +0000
Message-Id: <20261209-casey-ccf-clk-prep-v3-0-ed8c4cf6fe1f@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22PwY7CMAxEf6XKGSMnaUPgxH+sOCSOC1mgYZNSL
 UL99w2F4x58GGv8PPMUhXPkInbNU2SeYolpqEKvGkEnNxwZYqhaKFQGtUIgV/gBRD3Q5Qy3zDd
 Avwmt0eS8saIe1mUffxfo1+Gty91/M40v0seR+edev41vm/AVC5Su1zjumhB8h6GzzCj1FjVJS
 X7rbI/GUM/obdvVUeJFP8UypvxYGkxqgS1hW5T/hZ0UIEjjNpYsGRXc/hIHl9M65aM4zPP8B3W
 uslITAQAA
X-Change-ID: 20260320-casey-ccf-clk-prep-0b7d463cab68
To: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, u-boot-amlogic@groups.io, 
 u-boot-qcom@groups.io
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=17692;
 i=casey.connolly@linaro.org; h=from:subject:message-id;
 bh=RUwDc3KgptWqSDpYPNLmNxURMJDyXyzCdH8OPGH4OtA=;
 b=owEBiQJ2/ZANAwAKAQWDMSsZX2S2AcsmYgBrGbi2bJqaTEQqi3BG0+ZQfBm3XGo+dj0wHosh/
 ZqYN+sEglmJAk8EAAEKADkWIQS2UaFGPGq+0GkMVc0FgzErGV9ktgUCaxm4thsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwzLDIACgkQBYMxKxlfZLbdzw/9F0x5vHmne9GSA6ejgwukvjkHEoSVeaJ
 v1EtqOW+cU3l7XOVd+0UzSPXlvBJ2FvrSVZHEhxFVTJM68g4b6g2ljbz+fL/CfiF3vLZvaqAfwk
 jDJgHfCYgt0n+KlGp7Eb1HbFn1o8MzRFiuQxmrDzDcuHnahqzN1Tz/ExhmT65jRXiOWzD+ZvwAj
 lDas6hDfJXnZGPFaHFJLM7S2bwNOYrns5/Ughns7bqQ85PqX9KpEss86DCYGINor4zA8yNRcriD
 Dmo9/2XmiF7K4Bwx3qovr+C1U8C2fGlcG/2MYt6BaeQflCRmPvsTgG2Kim+PnKBFTbpXtDjIJ+Y
 pGhDOfDQf9M7LcW+FZF8bpz3A8+FZO4rYuU1lq0SrT3Jt7so77vGXDBzON2wT9xQ4/2YX8Fa6x1
 h9jPcZVhLZNbeA0kBCGYHG9pdvEtTr3OT+DAtXikwUXc2lX5iq8F5D5d6awYNsN3HPeJM6eVQrW
 M6BNgz6dL63RC8taZv5D4vBI/LtSmWcHj9Ehyypni6y9IfAiHqiRZTMz8nDVoJn7Ipw7uD3XykO
 jrb0UUBU3FnuGawpqghysGDHzeZh+vDZmGbF6tWdEM19b+3Dj4ekaNXhgw1zhJlTowCkvAo7r7x
 z94NsSSUcfVNWjZUxW3fqNNfLZEayNolSOtRFb/hjWpPBGpFqkrI=
X-Developer-Key: i=casey.connolly@linaro.org; a=openpgp;
 fpr=83B24DA7FE145076BC38BB250CD904EB673A7C47
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adjusts the clock framework in preparation for the addition
of full Linux CCF support. Most of the changes here are standalone
improvements which is why this is a separate series.

Patch 1 deals with some tech debt by fixing the function prototype for
clk_set_rate(), it can return a negative errno (and some drivers do
this) but the prototype is an unsigned long. This should help encourage
better error checking. Patch 2 does the same for clk_get_parent_rate().

Patch 3 fixes the sandbox UCLASS_CLK clock, whose set_rate op returned
the old rate rather than the new one. This doesn't match the
documentation nor any real implementation, so the test expectations are
adjusted too.

Patch 4 moves the existing U-Boot CCF port to clk/uccf so it's easier to
keep track of once the Linux CCF versions of the drivers are added.

Patches 5 and 6 then move the basic (not CCF specific) fixed factor/rate
clocks and the UCLASS_CLK sandbox clock to clk/basic, these may also be
used with U-Boot CCF but are incompatible with Linux CCF.

Patch 7 renames struct clk_ops to clk_ops_uboot, unfortunately these
ops are totally incompatible with Linux CCF. I went with this approach
rather than using a different name for the Linux clk_ops mostly because
it reduces the diff for ported Linux clock drivers.

Patches 1 and 7 touch every clock driver, so they are generated by
scripts which are included in the commit messages. They can be re-run
to check the result, or to regenerate the patches after a rebase.

Patch 8 splits the generic clk functionality out of clk-uclass.c into
clk-common.c, so that it can be shared with CCF once clk-uclass.c is no
longer built.

Patch 9 introduces clk_prepare/unprepare and associated functions. These
are no-ops for UCLASS_CLK but will do real work for CCF_FULL. Most
drivers should use clk_prepare_enable() but CCF will automatically
prepare unprepared clocks to aid in the transition.

While it might be convenient to remove support for prepare/unprepare,
there are relevant usecases for it for clocks that can't necessarily
be enabled or that need things like PLL tuning which only needs to be
done once.

Patches 10 and 11 move the uCCF clk-provider.h out of the way
(leaving a wrapper behind) and move the CLK_* flags, which are the same
as Linux, into the common header.

This has been tested on SM8650 which will be the first platform to adopt
CCF_FULL.

---
Changes in v3:
- Rebase on v2027.01-rc4
- Generate the clk_set_rate() conversion and the clk_ops rename with
  scripts, included in the commit messages.
- SANDBOX_CLK_CCF now depends on CLK_CCF and the sandbox defconfigs
  enable CLK_CCF.
- clk_prepare_enable() and clk_disable_unprepare() are now real
  functions instead of macros, with stubs when CCF_FULL disabled.
- Define clk_prepare_bulk() and clk_unprepare_bulk(), and fix
  clk_unprepare_bulk() calling clk_prepare().
- Move the sandbox set_rate fix, the clk_sandbox move, the clk-uclass.c
  split, the clk-provider-uccf.h move and the clock flags move into this
  series from the CCF_FULL series.
- Order the fixes first.
- Link to v2: https://patch.msgid.link/20260401-casey-ccf-clk-prep-v2-0-16a78c8c62da@linaro.org

Changes in v2:
- Added prepare/unprepare stubs for clk-uclass
- Link to v1: https://lore.kernel.org/u-boot/20260319-casey-ccf-upstream-v1-0-4df2ee2226da@linaro.org/

To: Tom Rini <trini@konsulko.com>
To: Lukasz Majewski <lukma@nabladev.com>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: Casey Connolly <casey.connolly@linaro.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.u-boot-project.org
Cc: u-boot-amlogic@groups.io
Cc: u-boot-qcom@groups.io

---
Casey Connolly (11):
      clk: make clk_set_rate() return signed long
      clk: make clk_get_parent_rate() return signed long
      clk: sandbox: return the new rate from set_rate
      clk: move U-Boot CCF to clk/uccf
      clk: move fixed clocks to clk/basic
      clk: move clk_sandbox to clk/basic
      clk: rename clk_ops to clk_ops_uboot
      clk: split clk-uclass.c into clk-common.c
      clk: add clk_prepare()/clk_unprepare() and helpers
      clk: move the uCCF provider header to clk-provider-uccf.h
      clk: move clock flags to common clk-provider.h

 cmd/clk.c                                          |   2 +-
 configs/sandbox64_defconfig                        |   1 +
 configs/sandbox_defconfig                          |   1 +
 configs/sandbox_flattree_defconfig                 |   1 +
 doc/imx/clk/ccf.txt                                |   4 +-
 drivers/clk/Kconfig                                |  53 ++---
 drivers/clk/Makefile                               |  14 +-
 drivers/clk/adi/clk-adi-pll.c                      |   2 +-
 drivers/clk/adi/clk-shared.c                       |   4 +-
 drivers/clk/adi/clk.h                              |   2 +-
 drivers/clk/airoha/clk-airoha.c                    |   4 +-
 drivers/clk/altera/clk-agilex.c                    |   2 +-
 drivers/clk/altera/clk-agilex5.c                   |   2 +-
 drivers/clk/altera/clk-arria10.c                   |   2 +-
 drivers/clk/altera/clk-mem-n5x.c                   |   2 +-
 drivers/clk/altera/clk-n5x.c                       |   2 +-
 drivers/clk/altera/clk-s10.c                       |   2 +-
 drivers/clk/aspeed/clk_ast2500.c                   |   4 +-
 drivers/clk/aspeed/clk_ast2600.c                   |   4 +-
 drivers/clk/aspeed/clk_ast2700.c                   |   4 +-
 drivers/clk/at91/clk-generic.c                     |   4 +-
 drivers/clk/at91/clk-main.c                        |   8 +-
 drivers/clk/at91/clk-master.c                      |   8 +-
 drivers/clk/at91/clk-peripheral.c                  |   6 +-
 drivers/clk/at91/clk-programmable.c                |   4 +-
 drivers/clk/at91/clk-sam9x60-pll.c                 |  10 +-
 drivers/clk/at91/clk-sam9x60-usb.c                 |   4 +-
 drivers/clk/at91/clk-system.c                      |   2 +-
 drivers/clk/at91/clk-utmi.c                        |   4 +-
 drivers/clk/at91/compat.c                          |  30 +--
 drivers/clk/at91/pmc.c                             |   2 +-
 drivers/clk/at91/pmc.h                             |   2 +-
 drivers/clk/at91/sckc.c                            |   4 +-
 drivers/clk/basic/Makefile                         |   8 +
 drivers/clk/{ => basic}/clk_fixed_factor.c         |   2 +-
 drivers/clk/{ => basic}/clk_fixed_rate.c           |   4 +-
 drivers/clk/{ => basic}/clk_sandbox.c              |   8 +-
 drivers/clk/clk-cdce9xx.c                          |   4 +-
 drivers/clk/clk-common.c                           | 224 ++++++++++++++++++
 drivers/clk/clk-common.h                           |  23 ++
 drivers/clk/clk-gpio.c                             |   2 +-
 drivers/clk/clk-hsdk-cgu.c                         |   4 +-
 drivers/clk/clk-renesas-pcie.c                     |   2 +-
 drivers/clk/clk-stub.c                             |   4 +-
 drivers/clk/clk-uclass.c                           | 210 +++--------------
 drivers/clk/clk-xlnx-clock-wizard.c                |   4 +-
 drivers/clk/clk_bcm6345.c                          |   2 +-
 drivers/clk/clk_boston.c                           |   2 +-
 drivers/clk/clk_k210.c                             |   4 +-
 drivers/clk/clk_octeon.c                           |   2 +-
 drivers/clk/clk_pic32.c                            |   4 +-
 drivers/clk/clk_scmi.c                             |   4 +-
 drivers/clk/clk_versaclock.c                       |  22 +-
 drivers/clk/clk_versal.c                           |   4 +-
 drivers/clk/clk_vexpress_osc.c                     |   4 +-
 drivers/clk/clk_zynq.c                             |   4 +-
 drivers/clk/clk_zynqmp.c                           |   4 +-
 drivers/clk/exynos/clk-exynos7420.c                |   6 +-
 drivers/clk/exynos/clk-pll.c                       |   4 +-
 drivers/clk/exynos/clk.h                           |   2 +-
 drivers/clk/ics8n3qv01.c                           |   4 +-
 drivers/clk/imx/clk-composite-8m.c                 |   8 +-
 drivers/clk/imx/clk-composite-93.c                 |   2 +-
 drivers/clk/imx/clk-frac-pll.c                     |   4 +-
 drivers/clk/imx/clk-fracn-gppll.c                  |   4 +-
 drivers/clk/imx/clk-gate-93.c                      |   4 +-
 drivers/clk/imx/clk-gate2.c                        |   4 +-
 drivers/clk/imx/clk-imx6q.c                        |   2 +-
 drivers/clk/imx/clk-imx6ul.c                       |   2 +-
 drivers/clk/imx/clk-imx8.c                         |   4 +-
 drivers/clk/imx/clk-imx8.h                         |   2 +-
 drivers/clk/imx/clk-imx8qm.c                       |   2 +-
 drivers/clk/imx/clk-imx8qxp.c                      |   2 +-
 drivers/clk/imx/clk-imxrt1020.c                    |   2 +-
 drivers/clk/imx/clk-imxrt1170.c                    |   4 +-
 drivers/clk/imx/clk-pfd.c                          |   4 +-
 drivers/clk/imx/clk-pll14xx.c                      |   8 +-
 drivers/clk/imx/clk-pllv3.c                        |  18 +-
 drivers/clk/intel/clk_intel.c                      |   2 +-
 drivers/clk/mediatek/clk-mtk.c                     |   6 +-
 drivers/clk/mediatek/clk-mtk.h                     |   2 +-
 drivers/clk/meson/a1.c                             |   4 +-
 drivers/clk/meson/axg-ao.c                         |   2 +-
 drivers/clk/meson/axg.c                            |   2 +-
 drivers/clk/meson/clk-measure.c                    |   2 +-
 drivers/clk/meson/g12a-ao.c                        |   2 +-
 drivers/clk/meson/g12a.c                           |   4 +-
 drivers/clk/meson/gxbb.c                           |   4 +-
 drivers/clk/meson/s4.c                             |   4 +-
 drivers/clk/microchip/mpfs_clk_cfg.c               |   4 +-
 drivers/clk/microchip/mpfs_clk_msspll.c            |   2 +-
 drivers/clk/microchip/mpfs_clk_periph.c            |   2 +-
 drivers/clk/mpc83xx_clk.c                          |   2 +-
 drivers/clk/mtmips/clk-mt7620.c                    |   2 +-
 drivers/clk/mtmips/clk-mt7621.c                    |   2 +-
 drivers/clk/mtmips/clk-mt7628.c                    |   2 +-
 drivers/clk/mvebu/armada-37xx-periph.c             |   4 +-
 drivers/clk/mvebu/armada-37xx-tbg.c                |   2 +-
 drivers/clk/nuvoton/clk_npcm.c                     |   4 +-
 drivers/clk/nuvoton/clk_npcm.h                     |   2 +-
 drivers/clk/owl/clk_owl.c                          |   4 +-
 drivers/clk/qcom/clock-apq8016.c                   |   2 +-
 drivers/clk/qcom/clock-apq8096.c                   |   2 +-
 drivers/clk/qcom/clock-ipq4019.c                   |   2 +-
 drivers/clk/qcom/clock-ipq5424.c                   |   2 +-
 drivers/clk/qcom/clock-ipq9574.c                   |   2 +-
 drivers/clk/qcom/clock-milos.c                     |   8 +-
 drivers/clk/qcom/clock-qcm2290.c                   |   2 +-
 drivers/clk/qcom/clock-qcom.c                      |   4 +-
 drivers/clk/qcom/clock-qcom.h                      |   2 +-
 drivers/clk/qcom/clock-qcs404.c                    |   2 +-
 drivers/clk/qcom/clock-qcs615.c                    |   2 +-
 drivers/clk/qcom/clock-qcs8300.c                   |   2 +-
 drivers/clk/qcom/clock-rpmh.c                      |   4 +-
 drivers/clk/qcom/clock-sa8775p.c                   |   2 +-
 drivers/clk/qcom/clock-sc7180.c                    |   2 +-
 drivers/clk/qcom/clock-sc7280.c                    |   2 +-
 drivers/clk/qcom/clock-sdm845.c                    |   4 +-
 drivers/clk/qcom/clock-sm6115.c                    |   2 +-
 drivers/clk/qcom/clock-sm6125.c                    |   2 +-
 drivers/clk/qcom/clock-sm6350.c                    |   2 +-
 drivers/clk/qcom/clock-sm7150.c                    |   2 +-
 drivers/clk/qcom/clock-sm8150.c                    |   2 +-
 drivers/clk/qcom/clock-sm8250.c                    |   2 +-
 drivers/clk/qcom/clock-sm8550.c                    |   4 +-
 drivers/clk/qcom/clock-sm8650.c                    |   4 +-
 drivers/clk/qcom/clock-x1e80100.c                  |   4 +-
 drivers/clk/renesas/clk-rcar-gen2.c                |   4 +-
 drivers/clk/renesas/clk-rcar-gen3.c                |   4 +-
 drivers/clk/renesas/compound-clock.c               |   4 +-
 drivers/clk/renesas/r8a78000-cpg.c                 |   6 +-
 drivers/clk/renesas/r9a06g032-clocks.c             |   4 +-
 drivers/clk/renesas/rcar-gen2-cpg.h                |   2 +-
 drivers/clk/renesas/rcar-gen3-cpg.h                |   2 +-
 drivers/clk/renesas/rzg2l-cpg.c                    |   4 +-
 drivers/clk/rockchip/clk_px30.c                    |   8 +-
 drivers/clk/rockchip/clk_rk3036.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3066.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3128.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3188.c                  |   4 +-
 drivers/clk/rockchip/clk_rk322x.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3288.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3308.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3328.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3368.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3399.c                  |   8 +-
 drivers/clk/rockchip/clk_rk3506.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3528.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3568.c                  |   8 +-
 drivers/clk/rockchip/clk_rk3576.c                  |   4 +-
 drivers/clk/rockchip/clk_rk3588.c                  |   8 +-
 drivers/clk/rockchip/clk_rv1108.c                  |   4 +-
 drivers/clk/rockchip/clk_rv1126.c                  |   8 +-
 drivers/clk/sifive/sifive-prci.c                   |   4 +-
 drivers/clk/sophgo/clk-cv1800b.c                   |   4 +-
 drivers/clk/sophgo/clk-ip.c                        |  30 +--
 drivers/clk/sophgo/clk-ip.h                        |  18 +-
 drivers/clk/sophgo/clk-pll.c                       |   8 +-
 drivers/clk/sophgo/clk-pll.h                       |   4 +-
 drivers/clk/spacemit/clk-k1.c                      |   2 +-
 drivers/clk/spacemit/clk-k3.c                      |   2 +-
 drivers/clk/spacemit/clk_ddn.c                     |   4 +-
 drivers/clk/spacemit/clk_mix.c                     |  20 +-
 drivers/clk/spacemit/clk_pll.c                     |   8 +-
 drivers/clk/starfive/clk-jh7110-pll.c              |   4 +-
 drivers/clk/starfive/clk.h                         |   2 +-
 drivers/clk/stm32/clk-stm32-core.c                 |  20 +-
 drivers/clk/stm32/clk-stm32-core.h                 |   2 +-
 drivers/clk/stm32/clk-stm32f.c                     |   4 +-
 drivers/clk/stm32/clk-stm32h7.c                    |   2 +-
 drivers/clk/stm32/clk-stm32mp1.c                   |   4 +-
 drivers/clk/sunxi/clk_sun6i_rtc.c                  |   2 +-
 drivers/clk/sunxi/clk_sunxi.c                      |   2 +-
 drivers/clk/tegra/tegra-car-clk.c                  |   4 +-
 drivers/clk/tegra/tegra186-clk.c                   |   4 +-
 drivers/clk/thead/clk-th1520-ap.c                  |   8 +-
 drivers/clk/ti/clk-am3-dpll-x2.c                   |   2 +-
 drivers/clk/ti/clk-am3-dpll.c                      |   4 +-
 drivers/clk/ti/clk-ctrl.c                          |   2 +-
 drivers/clk/ti/clk-divider.c                       |   4 +-
 drivers/clk/ti/clk-gate.c                          |   2 +-
 drivers/clk/ti/clk-k3-pll.c                        |   4 +-
 drivers/clk/ti/clk-k3.c                            |   6 +-
 drivers/clk/ti/clk-mux.c                           |   4 +-
 drivers/clk/ti/clk-sci.c                           |   4 +-
 drivers/clk/uccf/Kconfig                           |  19 ++
 drivers/clk/uccf/Makefile                          |  11 +
 drivers/clk/{ => uccf}/clk-composite.c             |  20 +-
 drivers/clk/{ => uccf}/clk-divider.c               |   4 +-
 drivers/clk/{ => uccf}/clk-fixed-factor.c          |   2 +-
 drivers/clk/{ => uccf}/clk-gate.c                  |   2 +-
 drivers/clk/{ => uccf}/clk-mux.c                   |   2 +-
 drivers/clk/{ => uccf}/clk.c                       |   4 +-
 .../{clk_sandbox_ccf.c => uccf/clk_sandbox_uccf.c} |   8 +-
 drivers/clk/uniphier/clk-uniphier-core.c           |   4 +-
 drivers/phy/cadence/phy-cadence-sierra.c           |   2 +-
 drivers/phy/cadence/phy-cadence-torrent.c          |   2 +-
 drivers/phy/mediatek/phy-mtk-hdmi.h                |   2 +-
 drivers/phy/mediatek/phy-mtk-mipi-dsi.h            |   2 +-
 drivers/phy/phy-stm32-usbphyc.c                    |   2 +-
 drivers/phy/phy-ti-am654.c                         |   2 +-
 drivers/phy/rockchip/phy-rockchip-inno-usb2.c      |   2 +-
 drivers/phy/ti/phy-j721e-wiz.c                     |   8 +-
 drivers/power/domain/imx8mp-hsiomix.c              |   2 +-
 include/clk-uclass.h                               |   8 +-
 include/clk.h                                      | 160 ++++++++++++-
 include/linux/clk-provider-uccf.h                  | 256 +++++++++++++++++++++
 include/linux/clk-provider.h                       | 249 +-------------------
 include/sandbox-clk.h                              |   2 +-
 test/dm/clk.c                                      |  24 +-
 210 files changed, 1189 insertions(+), 909 deletions(-)
---
base-commit: ddb50d58ee013903c11cb9a8f066cfe0b845b842

Casey Connolly <casey.connolly@linaro.org>

