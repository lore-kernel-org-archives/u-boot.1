Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7080606A681
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 15:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ESMYgMFG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ED0fSDSD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F59A4104B;
	Fri, 18 Dec 2026 15:31:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XqX2HJpxkyf4; Fri, 18 Dec 2026 15:31:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4DF0341026
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797607909;
	b=VgqoWP6Qa9vAM8SVYuMjL4WYZ5skB93UAiBTYUy59U6TYi2nIfyY8Sx/3uZuRKJEQArt
	 GGsjwa1N1Cj7/WxqXYmLTRB8psZafdHBF9yGk4gEwtNSqtUMJ0Hc7gXPf1VqTKnXPElee
	 ROHT2+fCbRHfalQZGji4vFDkEp11WMxTosI5gfKVW75UCKi/YgyHrq9JILBXnVh9jmlfD
	 bEtvH9ODID6c3qtIO+R3k5sn0tWXU0tTS5CiVIllPBO7lskkce3jRjkVFMwkSKM2Uphqd
	 xjLhKlVykU5O/40kmZ9IDJ1+IMN3pn8RbJ137KezViWuHZvjrr/m2Fp7SGc9d/2Yelg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607909;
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
	bh=WFk9bhKWvS+Ckl9HmWnEoBeFYSbgdXDElNQGTKpwBqw=;
	b=Yks314nr8nC4ak6z2jp9W0+9gJr6Bw/o43momAZ0NmLOnurtI+NEphzcOiyTPNPq8Znu
	 pKVT3mbrLIEJaERUHKBf13jrZvdmBiZbOqz63Xc77qP54eBaCLFLn8LIsX6uImP+I1weQ
	 Hmx7ql9UDqXxLsZk2HGJyFhQGjuCUM+hV+zM8X7jtfmeAZYMKtzIW8nuXj8dMzFPdxDtK
	 yFdTtBCtZBBzbRLRBbv1IV+bBT4bZQXRRZWjk59QgD5DBMBzGig9wGZFuzl9XFwNKHwVq
	 zgNiRRZqaqOZaG8DQB9hFtu05EsXDFS2O8oz8/GXCICtDfKaFvlLtNtAHF8Tw9OB5zA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ED0fSDSD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797607909;
	bh=WFk9bhKWvS+Ckl9HmWnEoBeFYSbgdXDElNQGTKpwBqw=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ESMYgMFGAVGoRXK6WMHu4JxchRPCSsvOiEffOYIPj4tcLH0uKSMlIDnBr+8kKcXhm
	 cPEIrIShHeg1wIgEsyYwsNm6Zz7h0Lz9TkOGHTvE6m9sfD0GK3nxeDwoiOaG394BTe
	 x4IeFVDQWI0WylojtDHolLLH9efg94A5srJPtIIg8SPX2RdamDa8aVG4JB0bAUgl/2
	 Df0mKszaME93/1HLvUhFcINz2JsZPnhrVKFr4KToDxr3bGQMpIuJyBq/yNdWE/sqRI
	 ZdHyl5mbQaxquCQA7hLP1VP6Td+oGeOEM7nmGpM0PWbGJrjbTxTd2OGSIcFNflbPu0
	 L0aBMB48gEjdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DF0341026;
	Fri, 18 Dec 2026 15:31:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 91EBA364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:31:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 782EC41026
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:31:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id phVfwdEBJxcL for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:31:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A960340C8C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42f; helo=mail-pf1-x42f.google.com;
 envelope-from=nathbappai@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ED0fSDSD
Received: from mail-pf1-x42f.google.com (mail-pf1-x42f.google.com
 [IPv6:2607:f8b0:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A960340C8C
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:31:46 +0000 (UTC)
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8f23caebb97so259974b3a.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 07:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797607905; x=1798212705;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=WFk9bhKWvS+Ckl9HmWnEoBeFYSbgdXDElNQGTKpwBqw=;
 b=ED0fSDSDQukja2Pjo+G25xjFIQ4INcb113ji3Muii0TlWS6a3HFtm1gocHgAFC7jpi
 pcg9nRlYH7jKhkGNsQx/Al1pVw6pBgBcbQskRbD31T/Ujw1lF3qoLdbs4ldQFzYYyslK
 vxsb33ZUtYFR6FkK9l7yfmkkmh0GIyFw5qw7/bLxvJJ9zuxD5E1hlko5enRV5H13+QZd
 t8dj9myzxOJXljMIPcBr1G5ef1dO2UBXqtFfKTg8lFIGmHYwyTu2wKpX7geXq1FioHhR
 G1vBhF8/OBpqHAPq+kUXusN+Pk3KvWLaLIzmT3XJrFDogHtjGLxt1rRLz05kkpNGtECG
 D01Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797607905; x=1798212705;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=WFk9bhKWvS+Ckl9HmWnEoBeFYSbgdXDElNQGTKpwBqw=;
 b=AnPdhj16kWt1SHbSDrXNnto7oFHKNcVzQWI5Ihg53jeGX/rr1/0j1sImsMfGBtN/nj
 adlM2zIhG62FpJVwgDXzoDqr5YgY8S2u2msEa9NY22CIgG7Dl4MBqXSoLIHb5PuRCcxL
 p2Qe3UroJL45NQNQf1GSCdbhogoaVZYeE1L9wPS3u92Er1/Reob191CkcQ3dda+tIKWc
 SEgF/YWXMdDzPHizOV6jDtOKPL7OuuLkK1JALRAqXXPBb/XogjK2pEMDmCCyoxAogsLL
 xWDbIg6bzHZHPVwfWDU+RaQeqpmU6Qhpve8ZlL+0utRqK1qBJ6Fq34hfX4kmKQknvVdu
 Z1qQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGXLR9QWYhqz7g9ztzGLySajvQjL04yN7wg6sDaETNbutUM4s44WdGIeR2V/TQDYoQv0+gN1BU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF6T0g/5OFIXafQaxBzIYBO08ZEl2IQ9SpVlp2EoD+cXqno1Syu
 QtbvR3cP67tp8y4LyeEZbBc412StfIOjNZ6qC5y/9X4E2rVROa522Cc3swU3suV3
X-Gm-Gg: AZFdTZeXGfSujAoLgBKHZyDtCKbzC8ufgAcbb2x9Pe+dKsGyrbn3Z87gxpmdDZdxRYg
 cNJXAO5vwAdOJ0kMhnNa7nG+hJJftLqFKfEA8RwjFBlAZOFaz5CzrqSoLyBMXuDY0J2ZkOXrnLr
 L8ICVOhBqi/Ehs6BV/b7KfzWMckjweyS+8pTIafjTvrb7lA3KLtowrIk5S9R8jwN5E3hL6DPHhy
 jwCpQljkDK3TtvcbIN4wzyhiQTCUCFOVhUcOWMuIaTgotBvjrpRxHVOeS/8Dt56JdcuYEL9Akny
 vmZYY2DMpzBVz0pp7a7neCSFiRQ/ylTRVHMjN+WxgWjoIKR91WXA5NUup4KBLsjiodqO87EvaQE
 lMxrgjFQB8cATqLlQ38ceXLsN1z6ROssH6Jjubi1IH931WSVm3kscKuL33MiONVoH3cDZ3dpKJf
 UokP0klLg/9j/J+XTaET6vmYujBv7Uq9WRC0kMU/6UzCHExDR8NS7s804zJZsOe4KMhjOAXdDaj
 1HnBH13OhCzluxikaCJ0xnw8Ug2syvgIBsyCwMto0j52wU7j9OwiXYEZ24Pmdoyj9tPtHffLk6i
 fbU2vOn7OnP/Ou1epT3RIxQ2uu34oOnhk/AY7t2mJ8GkQK+yJZcfSj7Y
X-Received: by 2002:a17:90b:17ca:b0:3ac:ffb8:183b with SMTP id
 98e67ed59e1d1-3b97029e940mr4723085a91.51.1797607905417; 
 Fri, 18 Dec 2026 07:31:45 -0800 (PST)
Received: from [192.168.0.102] ([223.223.137.62])
 by smtp.googlemail.com with ESMTPSA id
 d2e1a72fcca58-8f01bef44e6sm9620692b3a.9.2026.12.18.07.31.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:31:45 -0800 (PST)
From: Biswapriyo Nath <nathbappai@gmail.com>
Subject: [PATCH v2 0/2] qcom: rpm regulator support
Date: Fri, 18 Dec 2026 15:31:32 +0000
Message-Id: <20261218-qcom-rpm-regulator-v2-0-8739be39660f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Pyw6CQAxFf8XM2jHTioCu/A/jYoACozxkCkRj+
 HcLmLhz0SY3uXNO562YvCNWp81beRodu7aRgNuNSkvbFKRdJlmhwRAAI92lba39Q4aKobJ96zU
 EGCaYYRJkmZKHD0+5ey7Qy3XNPCQ3SvuZ9G146gax9WtN1cRsF5vIZxdC8HMVlWvuetxro/fGE
 sRobAz5uWXedYOtpFfvZKlZVzqWq17Ll0ZY6P+uH0GoKRwM2QiOGB3ORW1dteKmafoAeRUAFiM
 BAAA=
X-Change-ID: 20261127-qcom-rpm-regulator-1426b2d2b4dd
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Vincent Jardin <vjardin@free.fr>, Johan Jonker <jbx6244@gmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 ~postmarketos/upstreaming@lists.sr.ht, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607899; l=1675;
 i=nathbappai@gmail.com; s=20260718; h=from:subject:message-id;
 bh=OYNFCHmqtZqc1RH8+Wot06KmYfZ59B31mdibj6jpkOo=;
 b=RjcL/SSGwfnrBdw9RvTCKaGU2lS4Q+MH/rCaDJKjAwmJYg4qkM6jRLsa6JQ11YqObTZatKjXf
 hCigXHn+NSRCtyTLxLLqeQZpv1ONmQPC33+i/ZVHenaWAgq4ivfLm5R
X-Developer-Key: i=nathbappai@gmail.com; a=ed25519;
 pk=ATtK28d7wNTkFPtwgWLEaJ1T7ikcnGabljPw7CKsQ0Q=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series introduces support for the RPM regulators using GLINK
transport. The driver is taken from Linux, then modified and simplified
for U-Boot. This is tested with QCM2290 and SM6125 SoCs. Both devices
can enable regulators with this driver.

Signed-off-by: Biswapriyo Nath <nathbappai@gmail.com>
---
Changes in v2:
- Rebase on v3 of qcom-rpm-glink patch series.
- Specify the Linux version on which this driver is based.
- Link to v1: https://patch.msgid.link/20261127-qcom-rpm-regulator-v1-0-c150ea719275@gmail.com

---
Biswapriyo Nath (2):
      power: regulator: add Qualcomm RPM regulator driver
      configs: qcom_defconfig: enable RPM regulator driver

 configs/qcom_defconfig                       |   1 +
 drivers/power/regulator/Kconfig              |   9 +
 drivers/power/regulator/Makefile             |   1 +
 drivers/power/regulator/qcom_smd-regulator.c | 439 +++++++++++++++++++++++++++
 include/soc/qcom/smd-rpm.h                   |  45 +++
 5 files changed, 495 insertions(+)
---
base-commit: 3a77f030dd9d3ebaa00ad9f9fbb24ee14e765f63
change-id: 20261127-qcom-rpm-regulator-1426b2d2b4dd
prerequisite-message-id: 20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com
prerequisite-patch-id: 0347f4ff5c5483bcd34b4c138c8e8074ef64a710
prerequisite-patch-id: f422bbc7be1ea0f2e33d8dd06f5607c00c98c44c
prerequisite-patch-id: 64087b9e60e8e89e6b7d37597da9fba273bff337
prerequisite-patch-id: f9832cb14912069db6f51d3851af46725fabdcc1
prerequisite-patch-id: 5d8793c16eeb129f8d4e5e239af94d717478b0fa
prerequisite-patch-id: eb62a978ab09400a3a146f32a414c1c6bc155e02

Best regards,
--  
Biswapriyo Nath <nathbappai@gmail.com>

