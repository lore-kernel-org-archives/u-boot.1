Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF434606A32D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WW9NRT7M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebEbpFjs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 894358207D;
	Thu, 17 Dec 2026 08:00:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FKyhC50Z4QTF; Thu, 17 Dec 2026 08:00:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF3B4820A9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494451;
	b=O59h10a4vJVf2b40GkKrGToRXqZMplwoUEo7K+lrsI0y0c6Q1a0ImqQmrRYeMwQ/qN2X
	 3Nqb/TRkmIHRV3CPc+P8qsPwZrwuglTd0fdViEh/ijqkJkjliJsNKLgWvBy4Z9DK9ZVOS
	 Ir9DckvGFaSruGQv7X9pylEc//epKCcUwqgZWQi3Kxii+hWSru7F77CusNMpwSXSVpzg/
	 0g1JQwQWRAP3m9usfasAQJ4WHtxjJJXYvmjaYENMAZskboOAdTeituxX4H9C5EeVjSxnG
	 skPmqX+hdUg5GUuQEnxehO/ODnj1ai2NOzgMRmNEjQ31Ux5gt5uOdKZPrcp1xkRhWIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494451;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SgxiGAbIiW7Ld/yS2pmdFBD/GnXCmVb+oNnR0wDJOhI=;
	b=NF8/pDd+zAzcwzjYgcCltOvgZ1G5ms3OqseHuzgR8+DQ4il22f76QPfHYdW9HY0kv0h5
	 SHiJ1fXlRjcxbA4B8PZmDdH2tDov9Zdqr7y+cyqYOlOBmatFRr7lcysigDx641pIVMQ++
	 7DnoD7LPVsSazPd4+zY70kxqZhxOB0xMNW+CLcq3UNNPeS/F+QTBK9FIOt+mZrd+XWT5w
	 Wd/g7lfNwW1gPrCPJhDt7MxQ/+Lh4K4wvsQDHdopfFa9VclarvUNoKUKzrYbhcvy5U6Uf
	 uEE/S+FzqsMMZiDBaDabl/TnmcWKQxh7csXAt20OGdnzgLK13otJu7nqC4ktHM2ZLZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494451;
	bh=SgxiGAbIiW7Ld/yS2pmdFBD/GnXCmVb+oNnR0wDJOhI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WW9NRT7MeZQMUTfNek6wB/yE+bz5vStiNeIo5eMhIPRrTJQ9RIu10rLxW6ZlwBjN1
	 jJL0qX6Jy1NHJo0zfOacKKQvgSmv8i8TlIWklkZwhbdJbCHlJTS1xooVLJZOgb2I2I
	 YEYeGAnQHcIOg8a1e1gG7oUDmFt/7dPZi0vgDPo4e0SZY0ngh5982AqoKWf9zmEmD1
	 O3OJRCaKpMRrR8KnIFjTWm7tQEjuGkpvGfMvZdjLCnJYA94blfmYJrXLj0AL77LepF
	 z1pO+1w/58oMSoxbf/0HBQ0At1IaQ51lUJhakXdCAcnXVSYIKEnv9rvwl5enwnlwks
	 26Px8bqz35kLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF3B4820A9;
	Thu, 17 Dec 2026 08:00:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7CD2875E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6EAC540E04
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f48nzGHN-RM2 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:00:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C80A340DFA
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=ebEbpFjs
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C80A340DFA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3651040869;
 Thu, 17 Dec 2026 08:00:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6701F00936;
 Thu, 17 Dec 2026 08:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494448;
 bh=SgxiGAbIiW7Ld/yS2pmdFBD/GnXCmVb+oNnR0wDJOhI=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=ebEbpFjs7coTdA/bJhJ1Fd2uSi9ypIqzjmDTekrOcWKPrtxow2nvYf32zw5AttypS
 hIleEnIq6etEd/+iVRA3jQinBMwtwB7xmLWdJvdzXrmYrHJLNHkOWrjbw+mpsoSr6J
 Bh0EbVDcwu4YNbL++ZolK3IoeMUN/fHr2bT0kXOVfNHhc7Woc7AA4gVT2gv2cThzoz
 HE9vSBNhMK5ZsjCHOlwl72b+OKrL3GAjypcJNrrlHGum/eJdVZZZQaicJIx4Wp5E1J
 Nbkc0Cp7YcHt4Tdl2L8dOAw7mXJwL9RztJfkQzRYzaIP/Z/wEbHgws2Cg0N9yqlxZ6
 SP0Zb2W4ag+7A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] board: qualcomm: tfa-optee: enable the OP-TEE
 library
From: Sumit Garg <sumit.garg@kernel.org>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Pavan Kondeti <pavan.kondeti@oss.qualcomm.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261203-monaco-ventuno-q-v3-1-a244055e5e5d@oss.qualcomm.com>
References: <20261203-monaco-ventuno-q-v3-0-a244055e5e5d@oss.qualcomm.com>
 <20261203-monaco-ventuno-q-v3-1-a244055e5e5d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:30:40 +0530
Message-Id: <179749444053.26825.10275894782896758622.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=895;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=MtgmaNAW9xhIZOYF43FxSYaNU7FBvZQFJxgLEooTuEg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp63+Yxw56/turseTF/xZKOlSkFlvfcHq+Q2uq/q8V
 nn6zqcCO0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAiF3cxMqzU9dsl3p1/KOvc
 6wvnNQLVe/64J3ztC1Yz//znhum9D58ZGT5+Wfr5j6SPUA539OFykfKt++q8Ni3rjJmZn3RjuVx
 mLAMA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> OPTEE_LIB defaults to y when OPTEE is set, but that default never
> applies here: qcom_defconfig leaves OPTEE off, so its .config records
> "# CONFIG_OPTEE_LIB is not set", and merging tfa-optee.config on top
> turns OPTEE on while the explicit "not set" survives. Without
> OPTEE_LIB, optee_copy_fdt_nodes is a stub, the /firmware/optee node
> never reaches the OS device tree and Linux does not bind its OP-TEE
> driver.
> 
> Enable OPTEE_LIB in the fragment, next to OPTEE. An imply or default
> in Kconfig would be overridden the same way.
> 
> Fixes: 8459d9c3b415 ("board/qualcomm: Introduce TF-A and OP-TEE config fragment")
> Reviewed-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
