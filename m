Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DB3606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=o0dmEN/6;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JvATecYc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 763FD40550;
	Thu, 10 Dec 2026 14:48:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qezvlu4v6IRf; Thu, 10 Dec 2026 14:48:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 925B14055C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796914112;
	b=Nw2lLnkeg9cjJXi9LfRksppz5R3ZpYgU2ptVbJsasSaMF4bPrm9dtYjhawXf8KLJYP0x
	 TRviICgYQJIDCDkaLXnlPE6W+ESaVN19sSkgJs09FLUy60LhzwoEloLtjH9IfCSmZZrdM
	 E/zhPykjT9Qyr6fZuoIZkzHuKC7lbY1h4Kuv/I6m8K97wr3ieBjYCG35uwFBo/+oVOmjs
	 SAqHPmY6hG9+vCPJGrmf33D+nXq6U0zr2qNboqRG8zcrpdPRbqDuH/IA2vqYUS6RK78xy
	 CKdtQsSjmnrCPS/SHv1zBLikbwxXliOh3fFCsYM1RTWgFP1Vbor7nceIMPudNqRz/3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914112;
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
	bh=plOWn4E6e5KC34R0wh16m9EAjgP+2tcIeIM/SIG0lUE=;
	b=eTE1TEIm5Xa3frq+S0hkhvBYp05PCSErZtAjBUDBXKXZpB7WPYtxXogIb2Cc84AIlvlx
	 z2zG3l3aIb6k4bYPD8CqXrifLFAaOud5MMg5XLKr+WA/1nHs3FQAcnn98EaMtupqw8NAC
	 0+5tIOhC9rIChElcCysV26CsP9DW/nqOzFqANgHdLdUMQ4pFkGKQJDoT5tV6TWyhYP/q1
	 0ssWMwI+U+DkvSRaxd7ZrqT9a4hA8St4VnGNTr6X9al0Q60zghXketvCCLFs9hg6eYL9v
	 8koI5SA8sz5l7anwOQnUPfTXO9Fjc9Fv+NxZRfov57q29whGBWif3ufkvpAIJGMnzZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796914112;
	bh=plOWn4E6e5KC34R0wh16m9EAjgP+2tcIeIM/SIG0lUE=;
	h=Date:From:Subject:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=o0dmEN/63J3O5mJWE1G5Dd+AajIHUAeRhyS0rc29KetgrsffOzTusqgG/UozIrdl9
	 2siE/hlADqXwK85mximddeOCR/InX1tYODC7zwBxvPMJt9ToXZJBM49NYHF7lmpvvQ
	 uUrd06WBD7rvtFdxgaEkJsKByLRterDowtX4F/K6U72QzMfwtUoLTXpWUgBQ0PidDU
	 bGqU/6YkqYh/mbbrQ9npWacCTjT/ymXsBw3BxiSGRjCvj09oHlvyPwf80Of8oJ0QBa
	 AfYFSZsU3D/U+0joMRqkn3zf9rvObW6MsXSnSEzebwIjLcjBf7Ydlt7YI1Ux4fOuEj
	 lEjrBV1auhNoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 925B14055C;
	Thu, 10 Dec 2026 14:48:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DDDF0317
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:48:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C3EEF606A8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:48:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XHJRIrpL2eXx for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 14:48:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 87C8360653
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=JvATecYc
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 87C8360653
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 14:48:30 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso647205f8f.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 06:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796914108; x=1797518908;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=plOWn4E6e5KC34R0wh16m9EAjgP+2tcIeIM/SIG0lUE=;
 b=JvATecYc0qtLfKTcZzDDwcbZhJDKEkQ44R709L6XqZX4Hl4O84kv093EmM8T3XOK3i
 RtmAGmwO071sla+z6ssqr2cULHEXsKNtjRpZoAk3GRGb8F4Ea98CFZp/FgjRjdwuXrfn
 mCjK2RCc+JVHDS+ajTGNYOK7jkN0rBClVnWuipiCFAQ9YMXTrzWAHAM9foNbi77aUMaP
 g+uTNGCoZb7RlAZCHHZkK7n8guZJx0RKh6kH202qbb8RvIMxxjx2sPqiIMmB/ClDxPxr
 4Ez+Dugdi3F2cQwVb82ej5fOsYCXFtpIV26VK0phsrgYYv1jryp8Dff4fSKl6dvX3FKE
 Bw4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796914108; x=1797518908;
 h=content-transfer-encoding:content-type:in-reply-to:organization
 :autocrypt:content-language:references:cc:to:subject:reply-to:from
 :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=plOWn4E6e5KC34R0wh16m9EAjgP+2tcIeIM/SIG0lUE=;
 b=TGiq0GIsqzFHOcaXXhLGU4QJQWgSeFmbmYqOsprrBQjcghjUA3kEQgzVz3hsbUwXCG
 /rq/SUn1EkxDxeO4RVigx635yNNgsPS0Mozi50SHJaylAF/R7bJeifVddVvUx8oX0jCR
 SbILHDw2Ho4RG9X+iB97VsdLnX6slH4LIHR4jBRDddshoCqpyBdAaWslen4Hrm4An9N/
 HWpW4iW3nX1oyNe5Du2K8nchRNBVDKStisxdBme+kKUuFkKkcEkWQq+17+o43uakjecw
 e95uhQ6eOI1TSu4aXsgHNlQB4/PnKh//3QxcnHybZMYB7gsHRKUMCLG5qEnkqeJfUAFv
 tq+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFdHS5NjYerog2ZnhXPvv/pNxgfxuRcmjuXED6nW9u8llNndU8Z6M9goagNhDnM8J2JF+5P9GU=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHW63PMwauzH08IT6rJhZ0A1HUtx5SMdWdarD/0txXazSHvLrEB
 Q7i7/q8h34IGGU/IfXSIfNthW+w33NBuc96P/J4IMotqzz8aGfwicrHMOiNcXTvXSDs=
X-Gm-Gg: AZFdTZerDh28TALTjYYECCL645jynzBnicH7LGUfpq52BLDKeKpMls2b8NFv1yXPKzQ
 swM3/j7i/CsZnZohrUUXDGN53FWBfaJ/09npMTZDQ8211+gLkGRq+JS1418lhNAy7r8ue8RzyNO
 Axkt3JuCWOXLLYgSOaKucsTp8S5JuTDfsx7eSVEtIQ6LINl2KpyzVwwy6H0CTa/fh3ZHyoc7IXB
 5Yc1PR8TQrcvOk7FDEf08Mykyw/KdAlpgSJuL17kk9aX8X32dbvxg4VDGvRKqsNI7dA+5Xs1CfE
 5hVEpC6k9C0S6CBVG8+JepgFZnWgDHJYZzFjbzZ6lwl7WxRJVoYb/l9fPTmZ7Xd+ZJjXdqxuQI3
 JVghwk7ghm6UaMmuEDKk7HGWqaG3eoN9RFaxqIFpv2Kz8Nu2v0pIsP3ga5zI/QL/SfleMZAx0FU
 tfRIgSxQqm6D0bina8o51DtV3AVRCqDAtfDTOeU0ssR0Iaewe3rsJ5rRYW3+5PBA52fe8QLnbGl
 J11d1OInefOzhmLI4/sQ/kcQYI7/yfoU6sq4jBj8xelIrHIb8Au+AbtsbLpw8Atuv1XicaCZVug
 S7/VWMd2zyeH1Yrdy1is1B5cng/tN43E08ZXiCRZIyTCZZ5o1iURMWQHXN2a0yQOzL068RHc9sT
 Nnll2d72J
X-Received: by 2002:a05:6000:18ac:b0:4d7:a608:3795 with SMTP id
 ffacd0b85a97d-4e04888e294mr11416215f8f.23.1796914107888; 
 Thu, 10 Dec 2026 06:48:27 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268?
 ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e192e12b29sm7123137f8f.8.2026.12.10.06.48.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 06:48:27 -0800 (PST)
Message-ID: <93195ce2-d516-4338-8bee-348ba42be916@linaro.org>
Date: Thu, 10 Dec 2026 15:48:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v4 4/5] ufs: core: wire MCQ into probe, operational setup, 
 and command path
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
References: <20261210-ufs-mcq-v4-0-65b56cb79cf3@oss.qualcomm.com>
 <20261210-ufs-mcq-v4-4-65b56cb79cf3@oss.qualcomm.com>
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
In-Reply-To: <20261210-ufs-mcq-v4-4-65b56cb79cf3@oss.qualcomm.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 15:42, Bhaskar Valaboju wrote:
> Select MCQ at probe time the way Linux does: use it when the
> controller advertises MASK_MCQ_SUPPORT and the vendor
> mcq_config_resource hook can locate the MCQ register banks, with no
> U-Boot-specific devicetree property. The hook is called before memory
> allocation, so a controller whose MCQ register banks cannot be
> located (for example because its devicetree node has no "mcq" reg
> region) keeps using SDB instead of failing link startup.
> 
> When hba->mcq_enabled, route the transfer-request list base
> programming, run-stop enable, memory allocation, command submission,
> and OCS readback through the new ufshcd_mcq_*() calls instead of the
> legacy SDB doorbell path; task management (UTMRL) is unaffected
> either way, since MCQ only replaces the transfer-request path.
> 
> Signed-off-by: Bhaskar Valaboju <bhaskar.valaboju@oss.qualcomm.com>
> ---
>   drivers/ufs/ufs-uclass.c | 71 ++++++++++++++++++++++++++++++++++++++++++++----
>   1 file changed, 65 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/ufs/ufs-uclass.c b/drivers/ufs/ufs-uclass.c
> index b922012b740..608fff1cd51 100644
> --- a/drivers/ufs/ufs-uclass.c
> +++ b/drivers/ufs/ufs-uclass.c
> @@ -29,6 +29,7 @@
>   #include <linux/dma-mapping.h>
>   
>   #include "ufs.h"
> +#include "ufshcd-mcq.h"
>   
>   #define UFSHCD_ENABLE_INTRS	(UTP_TRANSFER_REQ_COMPL |\
>   				 UTP_TASK_REQ_COMPL |\
> @@ -416,13 +417,21 @@ static inline int ufshcd_get_lists_status(u32 reg)
>    * ufshcd_enable_run_stop_reg - Enable run-stop registers,
>    *			When run-stop registers are set to 1, it indicates the
>    *			host controller that it can process the requests
> + *
> + *			Task management is independent of SDB vs. MCQ
> + *			selection (MCQ only replaces the transfer-request
> + *			path), so its run-stop bit is always set. The
> + *			transfer-request run-stop bit only applies to the
> + *			legacy SDB path - in MCQ mode the queue itself was
> + *			already enabled by ufshcd_mcq_make_operational().
>    */
>   static void ufshcd_enable_run_stop_reg(struct ufs_hba *hba)
>   {
>   	ufshcd_writel(hba, UTP_TASK_REQ_LIST_RUN_STOP_BIT,
>   		      REG_UTP_TASK_REQ_LIST_RUN_STOP);
> -	ufshcd_writel(hba, UTP_TRANSFER_REQ_LIST_RUN_STOP_BIT,
> -		      REG_UTP_TRANSFER_REQ_LIST_RUN_STOP);
> +	if (!hba->mcq_enabled)
> +		ufshcd_writel(hba, UTP_TRANSFER_REQ_LIST_RUN_STOP_BIT,
> +			      REG_UTP_TRANSFER_REQ_LIST_RUN_STOP);
>   }
>   
>   /**
> @@ -467,15 +476,27 @@ static int ufshcd_make_hba_operational(struct ufs_hba *hba)
>   	ufshcd_disable_intr_aggr(hba);
>   
>   	/* Configure UTRL and UTMRL base address registers */
> -	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
> -		      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
> -	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl))),
> -		      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
> +	if (!hba->mcq_enabled) {
> +		/* In MCQ mode the SQ/CQ replace the UTRL */
> +		dma_addr_t utrdl_dma_addr =
> +			dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utrdl));
> +
> +		ufshcd_writel(hba, lower_32_bits(utrdl_dma_addr),
> +			      REG_UTP_TRANSFER_REQ_LIST_BASE_L);
> +		ufshcd_writel(hba, upper_32_bits(utrdl_dma_addr),
> +			      REG_UTP_TRANSFER_REQ_LIST_BASE_H);
> +	}
>   	ufshcd_writel(hba, lower_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
>   		      REG_UTP_TASK_REQ_LIST_BASE_L);
>   	ufshcd_writel(hba, upper_32_bits(dev_phys_to_bus(hba->dev, (phys_addr_t)(uintptr_t)(hba->utmrdl))),
>   		      REG_UTP_TASK_REQ_LIST_BASE_H);
>   
> +	if (hba->mcq_enabled) {
> +		err = ufshcd_mcq_make_operational(hba);
> +		if (err)
> +			goto out;
> +	}
> +
>   	/*
>   	 * Make sure base address and interrupt setup are updated before
>   	 * enabling the run/stop registers below.
> @@ -709,6 +730,9 @@ static int ufshcd_memory_alloc(struct ufs_hba *hba)
>   		return -ENOMEM;
>   	}
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_alloc(hba);
> +
>   	return 0;
>   }
>   
> @@ -915,6 +939,9 @@ static int ufshcd_send_command(struct ufs_hba *hba, unsigned int task_tag)
>   	u32 intr_status;
>   	u32 enabled_intr_status;
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_send_command(hba);
> +
>   	ufshcd_writel(hba, 1 << task_tag, REG_UTP_TRANSFER_REQ_DOOR_BELL);
>   
>   	/* Make sure doorbell reg is updated before reading interrupt status */
> @@ -964,6 +991,9 @@ static inline int ufshcd_get_tr_ocs(struct ufs_hba *hba)
>   {
>   	struct utp_transfer_req_desc *req_desc = hba->utrdl;
>   
> +	if (hba->mcq_enabled)
> +		return ufshcd_mcq_get_tr_ocs(hba);
> +
>   	ufshcd_cache_invalidate(req_desc, sizeof(*req_desc));
>   
>   	return le32_to_cpu(req_desc->header.dword_2) & MASK_OCS;
> @@ -2201,6 +2231,33 @@ static int ufs_start(struct ufs_hba *hba)
>   	return 0;
>   }
>   
> +/**
> + * ufshcd_mcq_init - Select MCQ or SDB for transfer requests
> + *
> + * As in Linux, MCQ is used whenever the controller advertises it and
> + * the vendor hook can locate the MCQ register banks (for example from
> + * the devicetree "mcq" reg region); otherwise fall back to SDB.
> + */
> +static void ufshcd_mcq_init(struct ufs_hba *hba)
> +{
> +	int err;
> +
> +	if (!ufshcd_mcq_capable(hba)) {
> +		dev_dbg(hba->dev, "MCQ not supported, using SDB\n");
> +		return;
> +	}
> +
> +	err = ufshcd_vops_mcq_config_resource(hba);
> +	if (err) {
> +		dev_dbg(hba->dev, "MCQ resources unavailable: %d, using SDB\n",
> +			err);
> +		return;
> +	}
> +
> +	hba->mcq_enabled = true;
> +	dev_dbg(hba->dev, "using MCQ\n");
> +}
> +
>   int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
>   {
>   	struct ufs_hba *hba = dev_get_uclass_priv(ufs_dev);
> @@ -2243,6 +2300,8 @@ int ufshcd_probe(struct udevice *ufs_dev, struct ufs_hba_ops *hba_ops)
>   	if (hba->quirks & UFSHCD_QUIRK_BROKEN_64BIT_ADDRESS)
>   		hba->capabilities &= ~MASK_64_ADDRESSING_SUPPORT;
>   
> +	ufshcd_mcq_init(hba);
> +
>   	/* Get UFS version supported by the controller */
>   	hba->version = ufshcd_get_ufs_version(hba);
>   	if (hba->version != UFSHCI_VERSION_10 &&
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
