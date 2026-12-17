Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AAF606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 09:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ro6j8uyf;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Iehtjo3D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F6AE60B2D;
	Thu, 17 Dec 2026 09:03:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YbLQxDSQQvec; Thu, 17 Dec 2026 09:03:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F041060EAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797498190;
	b=MCImrg0QF1p7BfWphsthBMTHA+YyfGJCRc1n+pogXUBGpU2BiWxW37HiB3F8qzoa233d
	 enC0VqhVQgbcSrichjZSMMp0vBkpl0NMdhglqQGeTYmzEgvjRWJhZtHTELWF3jY+IEeOC
	 jONFQI45bdtBwKfH17bxmPr0dsfmFlbWk/eFPC+Y1vk9GhfxOa5q/YSHDUsT4UzD1sNPi
	 x9za1EggLY7xlWvrD2n7DQfG8evwPT8t9uIy/0JG7yCgrXIBxvLdiT6wvCkj+w/er9Oof
	 36wfQmLz94FyQ0ttogtL7rR/VAsmR78jyr3AIdULRb7SNSeu8PJpE2MBngDfFtf0W1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797498190;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FRGomOJY/ZM/Y+gMzPI6nvnmE4+wHPDoMp0kqh8XtkE=;
	b=pPlly/eicrMs2YwlZ+j8vhwNICBFhO4xXrMrvhDaPwo+4gcjSLUrBD3b2lTpfdJ3ep9M
	 vK31pn7IKBYNbrWyrT3lQRuPtXzYKNGL+QKtZj6fZiBlCzqWFW4dm0foWmC1Wl9C/n2+O
	 MEQG8/Vu3hRDlMCm9AhBQfKVcvzhPyHdLV6+YCHdzIukpmIHmo8YoG93rjpVFXYoSscBS
	 YXF8WIbYjbLoYffr9qe+eHyZ1yTPZKH8+AoULgCTbAtB93Cg+HLGvlLyXYHzv6OWCdc3k
	 18F2AMJtYd9bSd1JvSETyoKWrVszrNIAiliHUCrqQsmwo2o9mo0aKizmUW01HcHTohw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Iehtjo3D;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797498190;
	bh=FRGomOJY/ZM/Y+gMzPI6nvnmE4+wHPDoMp0kqh8XtkE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ro6j8uyfFiWiGVdu4Y/bVGuCwAjE7SKBSJi0eX/jUu4raicSRLHSkRQw956C62OvG
	 7yi66Skunkdt9fwAgcwJB0ZYfJA3Ab94AR77DJ4Dzt9YLznvmsuRtH0gO0M2ZuZAAa
	 jU2k7aDErwtFM8MUDg8j0/3n9G7RGe1gV5y3JauMi/hOCsjk9+6q+uDt8DoH2vK2PA
	 ewPTWqRECKU+iKGMHBG2CxVCgVoAhtmz6KrLuubBARDsSdyy8l9eFqMe5BqL2BIjPF
	 dq2rj/sxfqYNc0zvuM1vfVMOGX9pKIOTNhewFUNMK5llY/suHJQb2hUtqOch4miSc3
	 ycDajNbs15cwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F041060EAA;
	Thu, 17 Dec 2026 09:03:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AE80111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F0CE060B56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hWLQRL1AgTOJ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 09:03:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C193960645
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Iehtjo3D
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C193960645
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 09:03:07 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c5552e47aa3so77803866b.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 01:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797498186; x=1798102986;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FRGomOJY/ZM/Y+gMzPI6nvnmE4+wHPDoMp0kqh8XtkE=;
 b=Iehtjo3DT0HYVoUT4NVWDiTmILECjcKoomKQWpnX7+1+H6YizHUqb9ZrV6YDVpsrNa
 VYEOi0fg1pF0HdUdjLbjRAppSrm8xOmOvtPXpIbqpkbDtYFMIbCUtAP0twuXCyTq1OyW
 IgxQbIHvk23a1CvgT1bMFDs6e952P7bhA5RUPoxgZ6IlgNbhyvTj+a5R+nbThupP2Vyu
 ZxmjWVnHWZayhlVJZxUDC/wiELkP19Nt5PU/A8vrInIh71IpDsin1Js+jRyyLyQSVGEh
 DzWitu1VzeLne292obL2HKZ6z4eoNManLEBQRkcjYOtJ9rKKzNYtEpw3Zf5v3iDN8THn
 K2Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797498186; x=1798102986;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FRGomOJY/ZM/Y+gMzPI6nvnmE4+wHPDoMp0kqh8XtkE=;
 b=20fbKMDQttvRkjBcSL/Ty0vOq7iVIdHgPzZN3/ErSiX3CREMM2BATwHHzipjIbxVmD
 NAx1oihb1Da+N85ltDST2LZgMx3ss3d1LJxyhW9M3d+z5yKPQ/m3jGXa6sAJEOA5AIgV
 WSLdTJ/ePJoBI0sWcW8ARarjXUx/x9SjY9sMXoqj8JfpW0rMMwBYXI3jQbL9vBMsfu6H
 pYpEt3YKGlAOvckT9FEA4jtfoV4HcSy14wDAY+2CojaJ2PdxDOuiIBTcDp1MuS0dSZPk
 ymqOvU0DkDHZP9KZNRkPtDcZQZSYnXyzyRXs0YdRjchWybfrB6SHsOzJhZCYCBUDgAiu
 +oRA==
X-Forwarded-Encrypted: i=1;
 AL+hErEGZ0bbVB5BYl0bBuG9pESYGXvwlOelggR5CeF3YYsJpb6D2OAPrAk6FJoYcXfI0pEsRGKa66Y=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGC8kTfbwSmufqMbK4vwq+4kmsAmFpu/Zen2STBOYN6QUk77aSv
 M9W8dG/2OJeUZ6d7Ii9VN0GnKzr/cgorwZs3hzkawvEQ/XRKQztmL1fHo4NxQBU4+zQ=
X-Gm-Gg: AZFdTZdgwot5SWhILFXp0TfuAXVkTxgt9e+lBA2ODQk8j0b+43qHzrPEYn6dM6FY3lW
 vphj8of0i4toIKrNg2arsEirSBq8lXfkoGMWR6SAO5rUBTTmJVJSVLWTTFh/+mTAevXGHqv5g/W
 yzNyIoKR/uQAMpsVp1Ih0hAemWSOE1h3GHVYa+3WDl9eZiE02EQ3FCuhtywDesKw+C7Le+bcznu
 2IXW0FaqaPZ3D2lAkm2HZ5Uc7scJ6I8I8Xxbr0k7Wbf/0S0WyAUcpGOyjKPtKaEdYVKumgTJ6Hp
 vuk2OJEKhz3nQSAZx7Bn3djF3i7WLuFAVyGPsO5Wey6+ei24wsKH37uamSMBLvA8r19+297w752
 oQOfhamzAo1OLv7HFU0ODpLAZA10kRXoI/+7lIOFSvcoDDG0vqrjgJE+DbWhzLjRIGac4U2dLaA
 zkLB90Vu/jqie4Ak5G41fRjBgirGQQq1q2nmUdRmNL+1EEwnj68wt4sI9kl/K10iZy4/kMJQgsi
 l6nrgR9FMPb658Gu9U4/Hcw0EQvnubt4V/CwxC3S554ZBkJAY0zjwilTeiw9kMsjej8+aomusFD
 Ehd3rjoeaH6yoQBtW5YsRm3TgKRjwipB/Hv6fCCDVmYGpo3KT8KtABvp2qKokLZ26xthi3s=
X-Received: by 2002:a17:907:3cd4:b0:c50:521f:13de with SMTP id
 a640c23a62f3a-c56a3760e5bmr79671266b.35.1797498185322; 
 Thu, 17 Dec 2026 01:03:05 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ec9c60c76asm371448f8f.6.2026.12.17.01.03.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 01:03:04 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Demeter Barna <me@fromdisposition.org>
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>
In-Reply-To: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
References: <20261114-sm8350-support-v1-0-414271f59474@fromdisposition.org>
Subject: Re: (subset) [PATCH 0/9] Qualcomm SM8350 support
Message-Id: <179749818435.547364.15150929796922943720.b4-ty@b4>
Date: Thu, 17 Dec 2026 10:03:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, 14 Nov 2026 02:21:54 +0000, Demeter Barna wrote:
> This adds the Qualcomm SM8350 (Snapdragon 888) to the generic Qualcomm
> target. It is based on v2027.01-rc2 and applies to qcom-next as well.
> 
> Patches 1-3 add the GCC, pinctrl and interconnect drivers, limited to
> what U-Boot drives: the QUP wrappers, UFS, the primary USB controller
> and SDCC2. Patches 4-8 add the SM8350 and PM8350 entries to existing
> drivers, and patch 9 enables the new drivers in qcom_defconfig. The data
> come from Linux v7.4-rc1.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ingterconnect (main)

[3/9] interconnect: qcom: Add SM8350 interconnect driver
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-interconnect/-/commit/984a8a759e6e82bcffd128045064e3b730330f01

-- 
Neil

