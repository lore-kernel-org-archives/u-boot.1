Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A39606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:41:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A/QpcSwQ;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Fs7K7+7T
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A1A4780D8C;
	Mon, 30 Nov 2026 16:41:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hidOGzM-X0KB; Mon, 30 Nov 2026 16:41:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE94B80BC0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796056882;
	b=OSOHbTtyXM9uZIPoeGfzjAmKqwY+aMM8Ng8Lqi/bTkOU1vVNFF9RIpPgoafQc6/CBTQX
	 3ribI1pZtzIqRMBdQuwMWYE40XjneoifdPXWA49sLqA8llDDVKsR1jRkE8nBW0y8X8wjV
	 Iv4xBx85vbZ4xLaXQqTqs6m69GZYIYEOX8UXx300W7OAP9edZqZyTftAuqiHC7Z97VTtA
	 /aD1NV6gsZBtZjyR+ZwQxGxQ8C8DeJxdW88AsLMaIZVT6kWaSssxPdBdkeFNgft304dYb
	 /mld8IR8WeOYz98LDgTmNs4K++Mw39WYDhZevBz9Bk2fz+wneYzolG1XyprKiNy9wGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796056882;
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
	bh=Hp2Bw4Irban3c9xKzDuohnn2FxujW2QtNpztI5PQVII=;
	b=ouwkpfTVdgUPHHwzhxFrOTR619g+gQfyJM56xu5Y5BDcfFDZFIw8LK8E54JbrWOVkKJI
	 XiE2qzIL1hHY9EoK7n5TGDD6m9OCWmuy1dCN51EAkYGqKJomTktLgKFU+0y0lGe98uK6P
	 33FaQgvzgiKUwnQWpm61j+86IyH9/OkZGX5tUWBUBvMjTdTmSZXpHDMKWZ1yXvXvyAiMI
	 BrcChNoPWjn/WoQky6vGnGx1j+yGh7/wPu/JB60RSto9Jw12X3eNYHH7FpI+tL8lEIsj8
	 DiFHN8LZ0x3gK33MIm5DXgdywS5F0ymFtm4Ib3eCZ3OLTHOiGIGPu0PpVSboS2hANNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796056882;
	bh=Hp2Bw4Irban3c9xKzDuohnn2FxujW2QtNpztI5PQVII=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=A/QpcSwQFVAfcnOl4eiuicVoOOZ4/eL94ADsv2Nz1wAplZpLK+935uM9xNthJThvq
	 jbJB9uFgw5UJnl9MRjvp5oOk93B7qAbvG3YW0eNfv4GPGPVAASjnQv1NKSV+GYEWed
	 Qxlzfurb7RzHW/Phoqv1mQfVYxds3B2lBvOkEdGmoy1MkdwQIzM0AEB0JrktEhA1+M
	 AiXdk6hVVLOoovG1JtcAPFRhQvQ4M+QJ52KWVuiRIHiNox2IEIPmSTrkZHFoPZuMef
	 QFnl4rOLeHpo2RUHqutHvvxGiivvsxmVsz4+gd0yjAszi9qi3pQSnxxBUD3kP1vAwK
	 ZynFGZSxUaqAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE94B80BC0;
	Mon, 30 Nov 2026 16:41:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4244D49D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:41:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3FB9540599
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:41:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y745MYdjgM62 for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:41:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 251F340561
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=Fs7K7+7T
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 251F340561
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:41:19 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so6389584f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 08:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796056878; x=1796661678;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Hp2Bw4Irban3c9xKzDuohnn2FxujW2QtNpztI5PQVII=;
 b=Fs7K7+7TY5PQtx/qMGerN/EeH9i+Q6kTfMz0mtED4Hyl6Asd5kQzAVq2trxwBgKqCA
 WinzaSWhDes6LwOYxZVJM32PGEWHf6HtbhZpG/Ry9BGvC99Vb3SPK9075erXn5pdEVEH
 Wydvf2QazalLwCtLntka2g6ryxj8EiX+H8TzlQ0sygF3m47Nv4o9PLvrWCgnAc4yFZqz
 XGw4pt2O+MHzNpVNK3U5B3kANn8wGuQzKS9801njeeIbBxyR/DrxSKwZC+i3zHmlhmP4
 17zEd151o1U6d8wUuzgzKBaabBLNinm9THHqUK3ha5A61jRY2CQ6nJ2KfqJfL3TBGdBB
 bQfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796056878; x=1796661678;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Hp2Bw4Irban3c9xKzDuohnn2FxujW2QtNpztI5PQVII=;
 b=sD8NlYrYhlu8dY4xGpogYtVcqy/ujhTld5dSmcXX+KgXMSHlykA5TIwBGamqdvEamt
 GO55Cqz3adET9gkjMPRot5noenAGZEJDC6TzjraWOyUUttqQZAYqGZ6RNBbWld2cabTV
 ULF8evjcJxfIGLxqMlJTFPp6d/3BsY5mPK06RtY0JM5vmDsFOSrCTu6j7H8Avl1kh2u4
 J8FgD0y9DPWuap8Ji9zPP4YX++n8mEDJAQ7cqU/csbNwSXuqhPH0+VpP7oerA3vbMuIW
 IuOXsVgro+KM29HIiFC2xg5EvSp+FrThob43bHlzkHrpUVjhm41g3iJw4MO194fG1fda
 +WQA==
X-Forwarded-Encrypted: i=1;
 AL+hErFnTg+8aexWe25gFNM+YZiZOzbWIkv4pzAoCXhJri8c84lGKnmiZrKneFCHTj/+d8RRw4wVR6E=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9Dx21yUKm/R5jtmpVuwU3OM2Lx5EldPwByZdi5ckUCQVH7nZgV
 GkiGa07UVtbmSTNSg4b+9mURFLBhNvOjfiIkH7RQ8yvCttPXbOYh7yx6PR8vKCw7MDo=
X-Gm-Gg: AZFdTZdjwVdj7z+12PFBVSMFer9bvISLYbwD1N5MLF9bG4xJggKGDXmci9G66k9Wdnk
 LSSpFpte/NWMa6tJxBJeyo0jQgCc4XCE7oukhUs+IgqMGHD26m7l10KrrIaoBRNq28itOtQ+g2s
 pJfKQ8jELPRT7JtdAqz/H4yPMV8GvtlL6u66t4FG8wC9Dm71gqGJANyUYAtZPuy6kXy7ibhizON
 PcS8B5K5mz79N0qeS6dNxy0fSgC3Xbvq+XR447CPyDZa63+yOuWeifwu5cvfelHC+nLJmnGU4T/
 zt0dPFZFDH1yALs+kPR5ZqTosfuc+FWgu4tJR7jYWgC0ftaE79XwDP/TUNrtFWFbnLQxJEpg74a
 U2i7Gxykqfo6wabf45vqMbIxhhrDbZnuhDD6JP+GU1riXuoEkB3+mMUOo8uuZxOXm+y8Ic4Dz39
 U2Tkt8nfSGmVcY3X2HetQgikyvZonmkGQa0Buc7FFygMsHP0+jxu0aI3ywF2DLChzQ5O8wZBceI
 SXB98pFndp2sMMwyNnQI2Q4kZqwxR/Ap4BZLG4Wk46xxws8XEHEgFOD9IPn6HedeZdk9C0hCChN
 S/RWzWX+CwmEBEZ24hCDEMbCg3LVFKjvwsZHz1QNdpTQWx3NivlSZ9jfd70qESXAwS5vBS7hTsF
 HFK74g778WZm2XNNTnquYElEbpQMr
X-Received: by 2002:a05:600c:4e8e:b0:4ba:59fa:510e with SMTP id
 5b1f17b1804b1-4bb8893014dmr687999265e9.23.1796056877551; 
 Mon, 30 Nov 2026 08:41:17 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:f889:c93:19f8:886d?
 ([2a01:e0a:106d:1080:f889:c93:19f8:886d])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853368d3sm910258375e9.1.2026.11.30.08.41.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:41:17 -0800 (PST)
Message-ID: <dd22c148-14dd-4bd0-819c-cf08fcb272fa@linaro.org>
Date: Mon, 30 Nov 2026 17:41:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/4] ufs: qcom: implement MCQ resource configuration for
 UFSHCI 4.0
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
 Federico Amedeo Izzo <federico@izzo.pro>
References: <20261129-ufs-mcq-v1-0-1a9552f4993e@oss.qualcomm.com>
 <20261129-ufs-mcq-v1-4-1a9552f4993e@oss.qualcomm.com>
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
In-Reply-To: <20261129-ufs-mcq-v1-4-1a9552f4993e@oss.qualcomm.com>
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

On 11/29/26 10:09, Bhaskar Valaboju wrote:
> Implement ufs_qcom_mcq_config_resource(), wired into
> ufs_qcom_hba_ops.mcq_config_resource, to locate the queue-0 config
> bank and its doorbell/interrupt-status register banks for this
> Qualcomm UFSHCI 4.0 controller generation.
> 
> QCFGPTR (REG_MCQCAP bits 23:16) is a read-only HW capability, but it
> is fixed for this controller generation, so it is hardcoded here
> rather than read at runtime; the value is confirmed against this
> board's own device tree, where the ufs_mem_hc node's "std"/"mcq"
> reg-names split is exactly 224 * 0x200 apart. The Operation/Runtime
> bank offsets within that region are vendor-specific placement, not
> fixed by the UFSHCI spec.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
>   drivers/ufs/ufs-qcom.c | 19 +++++++++++++++++++
>   drivers/ufs/ufs-qcom.h | 25 +++++++++++++++++++++++++
>   2 files changed, 44 insertions(+)
> 
> diff --git a/drivers/ufs/ufs-qcom.c b/drivers/ufs/ufs-qcom.c
> index 6357fd82e12..02007e07535 100644
> --- a/drivers/ufs/ufs-qcom.c
> +++ b/drivers/ufs/ufs-qcom.c
> @@ -649,12 +649,31 @@ static int ufs_qcom_device_reset(struct ufs_hba *hba)
>   	return 0;
>   }
>   
> +/**
> + * ufs_qcom_mcq_config_resource() - locate the MCQ Operation/Runtime
> + * register banks for this controller generation.
> + *
> + * The UFSHCI spec leaves the physical placement of these banks
> + * implementation-defined; see UFS_QCOM_MCQ_CONFIG_OFFSET in ufs-qcom.h.
> + */
> +static int ufs_qcom_mcq_config_resource(struct ufs_hba *hba)
> +{
> +	hba->mcq_cfg_base = hba->mmio_base + UFS_QCOM_MCQ_CONFIG_OFFSET;
> +	hba->mcq_sqd_base = hba->mmio_base + UFS_QCOM_SQD_ADDR_OFFSET;
> +	hba->mcq_sqis_base = hba->mmio_base + UFS_QCOM_SQIS_ADDR_OFFSET;
> +	hba->mcq_cqd_base = hba->mmio_base + UFS_QCOM_CQD_ADDR_OFFSET;
> +	hba->mcq_cqis_base = hba->mmio_base + UFS_QCOM_CQIS_ADDR_OFFSET;
> +
> +	return 0;
> +}
> +
>   static struct ufs_hba_ops ufs_qcom_hba_ops = {
>   	.init			= ufs_qcom_init,
>   	.get_max_pwr_mode	= ufs_get_max_pwr_mode,
>   	.hce_enable_notify	= ufs_qcom_hce_enable_notify,
>   	.link_startup_notify	= ufs_qcom_link_startup_notify,
>   	.device_reset		= ufs_qcom_device_reset,
> +	.mcq_config_resource	= ufs_qcom_mcq_config_resource,

So you allow MCQ for _all_ qcom ufs controller versions ?

>   };
>   
>   static int ufs_qcom_probe(struct udevice *dev)
> diff --git a/drivers/ufs/ufs-qcom.h b/drivers/ufs/ufs-qcom.h
> index 115565db7e9..e428d252339 100644
> --- a/drivers/ufs/ufs-qcom.h
> +++ b/drivers/ufs/ufs-qcom.h
> @@ -107,6 +107,31 @@ enum {
>   #define UNIPRO_CORE_CLK_FREQ_201_5_MHZ         202
>   #define UNIPRO_CORE_CLK_FREQ_403_MHZ           403
>   
> +/*
> + * MCQ configuration for this UFSHCI 4.0 controller generation. QCFGPTR
> + * (REG_MCQCAP bits 23:16) is fixed for this controller generation, so it
> + * is hardcoded here rather than read at runtime; the value below is
> + * confirmed against this board's own device tree (ufs_mem_hc's
> + * "std"/"mcq" reg-names split is exactly 224 * 0x200 apart).
> + */
> +#define UFS_QCOM_MCQCAP_QCFGPTR		224	/* 0xE0 */
> +#define UFS_QCOM_MCQ_CONFIG_OFFSET	(UFS_QCOM_MCQCAP_QCFGPTR * 0x200)	/* 0x1C000 */
> +
> +/* Operation/Runtime (doorbell + interrupt-status) bank offsets within the
> + * MCQ region - vendor-specific placement, not fixed by the UFSHCI spec.
> + */
> +#define UFS_QCOM_MCQ_SQD_OFFSET		0x5000
> +#define UFS_QCOM_MCQ_SQIS_OFFSET	0x5040
> +#define UFS_QCOM_MCQ_CQD_OFFSET		0x5080
> +#define UFS_QCOM_MCQ_CQIS_OFFSET	0x50C0
> +#define UFS_QCOM_MCQ_STRIDE		0x100
> +
> +/* Calculated address offsets, relative to mmio_base */
> +#define UFS_QCOM_SQD_ADDR_OFFSET	(UFS_QCOM_MCQ_CONFIG_OFFSET + UFS_QCOM_MCQ_SQD_OFFSET)
> +#define UFS_QCOM_SQIS_ADDR_OFFSET	(UFS_QCOM_MCQ_CONFIG_OFFSET + UFS_QCOM_MCQ_SQIS_OFFSET)
> +#define UFS_QCOM_CQD_ADDR_OFFSET	(UFS_QCOM_MCQ_CONFIG_OFFSET + UFS_QCOM_MCQ_CQD_OFFSET)
> +#define UFS_QCOM_CQIS_ADDR_OFFSET	(UFS_QCOM_MCQ_CONFIG_OFFSET + UFS_QCOM_MCQ_CQIS_OFFSET)
> +
>   static inline void
>   ufs_qcom_get_controller_revision(struct ufs_hba *hba,
>   				 u8 *major, u16 *minor, u16 *step)
> 

