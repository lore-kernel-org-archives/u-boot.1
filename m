Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073D4606A682
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 08:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iYjwfV6R;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LpxBtMvX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B31B4865B8;
	Thu,  3 Dec 2026 08:17:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gF18Iv21x-6r; Thu,  3 Dec 2026 08:17:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B33B8865AF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796285835;
	b=FLZCLTIN77kpZetPJbQxhrRZEWltlf2+yoqOiqTRhhcqigzUJ32kPREKaNrirXS5tpNA
	 sxWeRxUyLKRa8AuqI8xtjLBG9F5tFRARSM49jk9n4f5QkTK00t6GLaYK8O5DqKn+8KyM8
	 5X+8d78mxhkum1JSy8FxS68aHBWokGjEyDqrmhmJxmEez7SgOK730Ap1YwfQC4q13yiol
	 K2/7IMfLDZAt1S/ZyDGVKS7JcWRWgGdChMk4Ep4h70U39oQL5iF5dO0m0pB06j+PmJSeV
	 Jhk5wS8KP5lQ9PkbUk3m67ab97znKmdtAhsZSS8iF0BcQr/WS3TMsrcy2A+fkvxA/Tw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796285835;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Reply-To:Errors-To;
	bh=vtIcNcM/ZNEBacmpahmiCzUA01J9ABpNW5NkisPz7tw=;
	b=cbzOIdXGOhobpPigxUnkO3sHK7+V4PaKPyzOUObZenONvT3RDJaA02BZg1LiSOQVqlho
	 QGuIEqmEViGsRg6msMKpeHv1P8jBcDaMZeVS+aFwLbNFeSlbjE4D31lv5/VOv48/RLSMD
	 q/8FM58X5MTCXq+jEqv1otFaDa6pRrADUtJVU055SiniqryUpRpo4X46Wpw2fnc+fGajl
	 FDyX//eFG9hLxLC1iEyj+jeHdnQfTg28b9tQFRCaMt7ZXcb4XHbqFQqHCd3Dk/G1EJr52
	 5hW1QzrPbFJEQQoTP66A6a17A0jz75pmF6Fun9WaE71hrOl1YgcXGz9hGrqtJ2Bi2tg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796285835;
	bh=vtIcNcM/ZNEBacmpahmiCzUA01J9ABpNW5NkisPz7tw=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=iYjwfV6RzC6njBKw6a9KLrmpk5V9fgOOWxUiVzTV2b03Dxm/UBehBkRJErJ9t7TFS
	 It5fxP7NGb6t6atbH7xX6iIxQ95Xomz0XFYLIR7kvP6CrqETFsvmV0ndkmmgW2iKL7
	 hAZ3uWQ6dFkJYxo/+Tn+zMef/Pp0XzvcfdveJ+YBVK0JjtwuA2eD9PP+yVcLZUHOg+
	 gTF3IAROgHSIalUGcLszKiO3qgL5jV6HV7x3zu6a+vC+zVn65RkK8JFUKGl9nSACw1
	 xhO3ili8BSpKYeokhN+y17SQFynBH8vKtGr/zVChSoJO561oCCxyy/ztq39Miy2C84
	 48A2+TUBKXQfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B33B8865AF;
	Thu,  3 Dec 2026 08:17:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CEBD40D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:17:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7EC4840A8D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:17:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id idlW-Kwo417a for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:17:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4DB7F40A84
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=LpxBtMvX
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4DB7F40A84
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:17:10 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so8944013f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 00:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796285829; x=1796890629;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vtIcNcM/ZNEBacmpahmiCzUA01J9ABpNW5NkisPz7tw=;
 b=LpxBtMvXA/K2RtYj3LjVd0I7TkbPYgaH+8aFn+dpDHR4EJ+dxzP8yC6KwDaADhrfXN
 fXplt/UtjQ3nJA6EI8fgnv7BJx4iBHBngI4Uiv2CTYpfTA27lVK9KfMrhDJ9S079j/Z9
 kixKG8dIZNBOFLhMDYSZr1shP8sY0jMxUk/a0t91SBTn/qEWBXpfroG+bRMv8vHod9Ot
 z9sHzdZ0CuYB3HoBYtrZvdFs2B2IwoB51IiFiqe6qwr3V4+GkGT51jtOWS2RrFlNyRZD
 Rpn52Ne6L1br8aCl8OvnDBBzK80MOilDy6InTV0NLqC8FlVQ+4UW+KQJuYfGnmllflb9
 fUDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796285829; x=1796890629;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vtIcNcM/ZNEBacmpahmiCzUA01J9ABpNW5NkisPz7tw=;
 b=0n9HvE2cFrykD5+8PUawxuq1/VSM0LMXiUWXVi4jDMXxufH5AFTJjtiweM5LWLt2R5
 p0J/bfACs7pt/cBgPmxFPTMPQDYg+bgWwavkEB1x22HWKfnbJuUbFAgU949Haz58Kh63
 AvbbA79uIoHnD8uh1DZTVwU7A/UJ3WZKkbUChWNyRQ50/SZuWgts/2hom7/yLS1TARd5
 SNiA5IXl3mWL+1++9HrOiIx4m1SbHEVBRr7D+b89oQmv+T5JPK2MyXh0HxLZDHYfmIkK
 Kh8d4WeelQyjIwWd0tOKt1vqEo3CE9F8GO7C0EJZv9m5XsVPEQVeKf+02c8vVbco7ty/
 D28A==
X-Forwarded-Encrypted: i=1;
 AL+hErFY7FpJBGd78qPTyOBCDB2ZCIjyQQbJQLexbLprsyxgpmwZxYh/bHnWojoyaG7GhT4gxd9GPTg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8oj0fkTFMFgBWeomzOEDEwz+2E93AHbCT6yS9Ubn5XM9ieSenq
 ZJRjBFVUNzJGiYsXPOCf2RMGjrxy5MOXohFw3QUdyV5hYZgXk9U42u/16t6/0ozSBRU=
X-Gm-Gg: AZFdTZfKmPD14rBWosJhAl7++bQc9sMkwv/+qRFxKbK1Iy7UcG3HRdTsK/IFJod/paj
 lEiZCS6KFNQloFLix2B4UGHbQBMr5zRodbmQcPS+2sunL5fhHZEQcouo0g3e0o3HfqUgGcZjL3w
 8rvpqP2yEox74KTWPOSHn9qo3gZA+gQz0T6+BDVIj05xnDbB7SieungsQB/cBn3CQjgO86+z3O9
 I7hyubuFl3rE3WZQVMRRLnWIomvkaag4K9aezcVtqsWmEbDhRcyogL6SYu5OrotJH14yelUr/d4
 UGtTIO2VCC7QGpbAvI2kQDTZ85WdlyJx12lYxja76sxFjqY+ZG5AhHOxSeaLmMtfDtxvz0eSO3X
 uuhdh3ClhF8UzyKCDwtqRJ8vCcs0SGKxqTQjrTzGvcNWfF3tKBCuaQ9dHyXS6XVFmovjly6yjRZ
 XrAED4vToXz6JMV8fq8gvQEiJJkH0aPQuNC2M/i8Wkhgdk4mrYBpTWerG9EesDIbGifuhhOPtoa
 odBTxgtZu0gQt//HljQZHP/+6dt7hMZ57nbbPcdz/Je57lLthu0F65w6+u9kJjdYO3JW58isqyo
 lrIzXNJxLS9SshJh95JY4j1MB92Pb55WtzUG8feN89TNQhvkMWczhEIdS4mtnnikE6KfvCIyD7b
 LZJhO7rs=
X-Received: by 2002:a05:6000:4a0b:b0:4a7:4efc:11d0 with SMTP id
 ffacd0b85a97d-4abaf740155mr74057630f8f.12.1796285828839; 
 Thu, 03 Dec 2026 00:17:08 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b?
 ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm76549183f8f.25.2026.12.03.00.17.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 00:17:08 -0800 (PST)
Message-ID: <f68f50b6-8918-4e08-a972-ef1dccbc2138@linaro.org>
Date: Thu, 3 Dec 2026 09:17:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 2/5] ufs: core: add MCQ state to struct ufs_hba and
 vendor hook
To: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>,
 u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>,
 u-boot-qcom@groups.io
Cc: Bhupesh Sharma <bhupesh.linux@gmail.com>,
 Neha Malcom Francis <n-francis@ti.com>, Tom Rini <trini@konsulko.com>,
 Julien Stephan <jstephan@baylibre.com>,
 Macpaul Lin <macpaul.lin@mediatek.com>, =?UTF-8?Q?=C5=81ukasz_Majewski?=
 <lukma@nabladev.com>, Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Gopinath Sekar <gopinath.sekar@oss.qualcomm.com>,
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
 Federico Amedeo Izzo <federico@izzo.pro>, Johan Jonker <jbx6244@gmail.com>
References: <20261202-ufs-mcq-v3-0-b24e163aa980@oss.qualcomm.com>
 <20261202-ufs-mcq-v3-2-b24e163aa980@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261202-ufs-mcq-v3-2-b24e163aa980@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 14:27, Bhaskar Valaboju wrote:
> Add the mcq_enabled flag, the per-queue config/doorbell/interrupt-
> status register bank pointers, the SQ/CQ ring pointers, the
> head/tail slot tracking and the mcq_failed flag needed to run
> UFSHCI 4.0 MCQ, together with the struct cq_entry Completion Queue
> Entry layout that the CQ ring pointer refers to. Also add a new
> hba_ops.mcq_config_resource vendor hook (and its
> ufshcd_vops_mcq_config_resource() wrapper) that a controller driver
> implements to locate those register banks, since their placement is
> left implementation-defined by the UFSHCI spec.
> 
> The hook is called at probe time. A controller that advertises
> MASK_MCQ_SUPPORT but has no vendor glue for this hook, or whose hook
> fails, never gets hba->mcq_enabled set and falls back to the
> existing SDB path.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
>   drivers/ufs/ufs.h    | 37 +++++++++++++++++++++++++++++++++++++
>   drivers/ufs/ufshci.h | 36 ++++++++++++++++++++++++++++++++++++
>   2 files changed, 73 insertions(+)
> 
> diff --git a/drivers/ufs/ufs.h b/drivers/ufs/ufs.h
> index 9f55735602b..8f95b88ccdf 100644
> --- a/drivers/ufs/ufs.h
> +++ b/drivers/ufs/ufs.h
> @@ -531,6 +531,15 @@ struct ufs_hba_ops {
>   				   enum ufs_notify_change_status);
>   	int (*phy_initialization)(struct ufs_hba *hba);
>   	int (*device_reset)(struct ufs_hba *hba);
> +	/*
> +	 * Locate the MCQ Operation/Runtime register banks, which the
> +	 * UFSHCI spec leaves implementation-defined. Called at probe
> +	 * time, before memory allocation. Required for hba->mcq_enabled
> +	 * to ever be set: a controller that advertises MASK_MCQ_SUPPORT
> +	 * but has no vendor glue implementing this, or whose hook returns
> +	 * an error, falls back to SDB.
> +	 */
> +	int (*mcq_config_resource)(struct ufs_hba *hba);
>   };
>   
>   enum ufshcd_quirks {
> @@ -722,6 +731,26 @@ struct ufs_hba {
>   	struct ufs_pwr_mode_info max_pwr_info;
>   
>   	struct ufs_dev_cmd dev_cmd;
> +
> +	/*
> +	 * MCQ (Multi-Circular Queue) support. Only ever used for queue
> +	 * index 0 - this driver has at most one command outstanding at a
> +	 * time, so a single small SQ/CQ ring is all that's needed.
> +	 */
> +	bool mcq_enabled;
> +	void __iomem *mcq_cfg_base;	/* queue-0 SQ/CQ config bank */
> +	void __iomem *mcq_sqd_base;	/* SQ doorbell/runtime registers */
> +	void __iomem *mcq_sqis_base;	/* SQ interrupt-status registers */
> +	void __iomem *mcq_cqd_base;	/* CQ doorbell/runtime registers */
> +	void __iomem *mcq_cqis_base;	/* CQ interrupt-status registers */
> +	struct utp_transfer_req_desc *mcq_sqe_base;
> +	struct cq_entry *mcq_cqe_base;
> +	u32 mcq_depth;
> +	u32 mcq_sq_tail_slot;
> +	u32 mcq_cq_head_slot;
> +	u8 mcq_last_ocs;
> +	/* Set after a timeout or fatal error; the queue is no longer used */
> +	bool mcq_failed;
>   };
>   
>   static inline int ufshcd_ops_init(struct ufs_hba *hba)
> @@ -775,6 +804,14 @@ static inline int ufshcd_vops_device_reset(struct ufs_hba *hba)
>   	return 0;
>   }
>   
> +static inline int ufshcd_vops_mcq_config_resource(struct ufs_hba *hba)
> +{
> +	if (hba->ops && hba->ops->mcq_config_resource)
> +		return hba->ops->mcq_config_resource(hba);
> +
> +	return -EOPNOTSUPP;
> +}
> +
>   /* Interrupt disable masks */
>   enum {
>   	/* Interrupt disable mask for UFSHCI v1.0 */
> diff --git a/drivers/ufs/ufshci.h b/drivers/ufs/ufshci.h
> index 90cbf87a3a4..e06911f292f 100644
> --- a/drivers/ufs/ufshci.h
> +++ b/drivers/ufs/ufshci.h
> @@ -445,6 +445,42 @@ struct utp_upiu_header {
>   	__be32 dword_2;
>   };
>   
> +/**
> + * struct cq_entry - MCQ Completion Queue Entry
> + * @command_desc_base_addr: UCD base address DW 0-1
> + * @response_upiu_length: response UPIU length DW-2
> + * @response_upiu_offset: response UPIU offset DW-2
> + * @prd_table_length: Physical region descriptor length DW-3
> + * @prd_table_offset: Physical region descriptor offset DW-3
> + * @overall_status: Overall Command Status DW-4
> + */
> +struct cq_entry {
> +	/* DW 0-1 */
> +	__le64 command_desc_base_addr;
> +
> +	/* DW 2 */
> +	__le16  response_upiu_length;
> +	__le16  response_upiu_offset;
> +
> +	/* DW 3 */
> +	__le16  prd_table_length;
> +	__le16  prd_table_offset;
> +
> +	/* DW 4 */
> +	u8 overall_status;
> +	u8 extended_error_code;
> +	__le16 reserved_1;
> +
> +	/* DW 5 */
> +	u8 task_tag;
> +	u8 lun;
> +	u8 iid_ext_iid;
> +	u8 reserved_2;
> +
> +	/* DW 6-7 */
> +	__le32 reserved_3[2];
> +};
> +
>   /*
>    * UTMRD structure.
>    */
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
